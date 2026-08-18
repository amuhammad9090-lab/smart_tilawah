// lib/services/audio_service.dart
//
// Centralized recording + playback service used across the app
// (Setoran Bacaan, Tahsin lessons, Naghom lessons).
//
// This is the foundation for the future AI recitation-checking feature:
// once a backend/AI model is ready, `AudioService.lastRecordingPath`
// is the file to upload for analysis.

import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../utils/constants.dart';

/// Result of a stopped recording attempt.
class RecordingResult {
  final bool success;
  final String? filePath;
  final int durationSeconds;
  final String? errorMessage;

  const RecordingResult({
    required this.success,
    this.filePath,
    this.durationSeconds = 0,
    this.errorMessage,
  });
}

class AudioService extends GetxController {
  static AudioService get to => Get.find<AudioService>();

  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();

  /// True while actively recording.
  final RxBool isRecording = false.obs;

  /// True while the player is actively playing something
  /// (either a recorded take or a reference/reciter audio).
  final RxBool isPlaying = false.obs;

  /// Live elapsed seconds while recording.
  final RxInt recordingSeconds = 0.obs;

  /// Path of the most recently completed recording (persists after stop).
  final RxString lastRecordingPath = ''.obs;

  /// Which player source is currently active, so the UI can highlight
  /// the correct button ("dengarkan" vs "putar rekaman") — empty = none.
  final RxString activePlaybackTag = ''.obs;

  Timer? _recordTimer;
  StreamSubscription<PlayerState>? _playerStateSub;

  @override
  void onInit() {
    super.onInit();
    _playerStateSub = _player.playerStateStream.listen((state) {
      final playing = state.playing &&
          state.processingState != ProcessingState.completed &&
          state.processingState != ProcessingState.idle;
      isPlaying.value = playing;
      if (!playing) activePlaybackTag.value = '';
    });
  }

  // ---------------------------------------------------------------------
  // Permissions
  // ---------------------------------------------------------------------

  Future<bool> _ensureMicPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  // ---------------------------------------------------------------------
  // Recording
  // ---------------------------------------------------------------------

  /// Starts recording to a temp .m4a file. Returns false (with no state
  /// change) if permission was denied or a recording is already active.
  Future<bool> startRecording({String? fileNamePrefix}) async {
    if (isRecording.value) return false;

    final granted = await _ensureMicPermission();
    if (!granted) return false;

    final hasPermission = await _recorder.hasPermission();
    if (!hasPermission) return false;

    // Recording and playback can't run at the same time.
    if (isPlaying.value) {
      await stopPlayback();
    }

    final dir = await getTemporaryDirectory();
    final prefix = fileNamePrefix ?? 'rekaman';
    final fileName = '${prefix}_${DateTime.now().millisecondsSinceEpoch}.m4a';
    final path = '${dir.path}/$fileName';

    try {
      await _recorder.start(
        const RecordConfig(
            encoder: AudioEncoder.aacLc, bitRate: 128000, sampleRate: 44100),
        path: path,
      );
    } catch (_) {
      // Gagal mulai rekam (mis. storage penuh/device bermasalah) —
      // jangan biarkan state ke-update seolah lagi merekam.
      return false;
    }

    isRecording.value = true;
    recordingSeconds.value = 0;
    _recordTimer?.cancel();
    _recordTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      recordingSeconds.value++;
      if (recordingSeconds.value >= AppConstants.maxRecordingDuration) {
        stopRecording();
      }
    });

    return true;
  }

  /// Stops the active recording and validates its duration against
  /// [AppConstants.minRecordingDuration]. If it's too short, the file is
  /// discarded and [RecordingResult.success] is false.
  Future<RecordingResult> stopRecording() async {
    if (!isRecording.value) {
      return const RecordingResult(
          success: false, errorMessage: AppConstants.errorRecordingFailed);
    }

    _recordTimer?.cancel();
    final duration = recordingSeconds.value;
    final path = await _recorder.stop();
    isRecording.value = false;

    if (path == null) {
      return const RecordingResult(
          success: false, errorMessage: AppConstants.errorRecordingFailed);
    }

    if (duration < AppConstants.minRecordingDuration) {
      await _safeDelete(path);
      return const RecordingResult(
          success: false, errorMessage: AppConstants.errorRecordingTooShort);
    }

    lastRecordingPath.value = path;
    return RecordingResult(
        success: true, filePath: path, durationSeconds: duration);
  }

  /// Cancels an in-progress recording and deletes the partial file.
  Future<void> cancelRecording() async {
    _recordTimer?.cancel();
    if (isRecording.value) {
      final path = await _recorder.stop();
      isRecording.value = false;
      if (path != null) await _safeDelete(path);
    }
    recordingSeconds.value = 0;
  }

  /// Deletes the last saved recording (e.g. after a "re-record" tap).
  Future<void> discardLastRecording() async {
    if (lastRecordingPath.value.isNotEmpty) {
      await _safeDelete(lastRecordingPath.value);
      lastRecordingPath.value = '';
    }
  }

  /// Hands off ownership of the last recording (e.g. once it's been
  /// attached to a saved history entry) WITHOUT deleting the file, and
  /// resets the "ready to check" UI state for a fresh take next time.
  void releaseRecording() {
    lastRecordingPath.value = '';
  }

  bool get hasRecording =>
      lastRecordingPath.value.isNotEmpty &&
      File(lastRecordingPath.value).existsSync();

  Future<void> _safeDelete(String path) async {
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {
      // Ignore cleanup failures — not critical to app function.
    }
  }

  // ---------------------------------------------------------------------
  // Playback
  // ---------------------------------------------------------------------

  /// Plays a local file (e.g. the user's own recording). [tag] lets the
  /// UI know which button triggered playback (see [activePlaybackTag]).
  Future<bool> playFile(String path, {String tag = 'file'}) async {
    if (!File(path).existsSync()) return false;
    if (isRecording.value) return false;
    try {
      await _player.stop();
      await _player.setFilePath(path);
      activePlaybackTag.value = tag;
      await _player.play();
      return true;
    } catch (_) {
      activePlaybackTag.value = '';
      return false;
    }
  }

  /// Plays a bundled asset (e.g. reference qori pronunciation).
  /// Returns false if the asset is missing so callers can show a
  /// friendly "audio belum tersedia" message instead of crashing.
  Future<bool> playAsset(String assetPath, {String tag = 'asset'}) async {
    if (isRecording.value) return false;
    try {
      await _player.stop();
      await _player.setAsset(assetPath);
      activePlaybackTag.value = tag;
      await _player.play();
      return true;
    } catch (_) {
      activePlaybackTag.value = '';
      return false;
    }
  }

  /// Plays audio from a network URL (e.g. murottal streaming).
  Future<bool> playUrl(String url, {String tag = 'url'}) async {
    if (isRecording.value) return false;
    try {
      await _player.stop();
      await _player.setUrl(url);
      activePlaybackTag.value = tag;
      await _player.play();
      return true;
    } catch (_) {
      activePlaybackTag.value = '';
      return false;
    }
  }

  Future<void> stopPlayback() async {
    await _player.stop();
    activePlaybackTag.value = '';
  }

  @override
  void onClose() {
    _recordTimer?.cancel();
    _playerStateSub?.cancel();
    _recorder.dispose();
    _player.dispose();
    super.onClose();
  }
}
