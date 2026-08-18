import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthResult {
  final bool success;
  final User? user;
  final String? errorMessage;

  const AuthResult({required this.success, this.user, this.errorMessage});
}

class AuthService extends GetxController {
  static AuthService get to => Get.find<AuthService>();

  final RxBool isInitialized = false.obs;
  final RxBool isLoading = false.obs;
  final Rxn<User> firebaseUser = Rxn<User>();

  GoogleSignIn? _googleSignIn;

  bool get isSignedIn => firebaseUser.value != null;

  @override
  void onInit() {
    super.onInit();
    _bootstrap();
  }

  void _bootstrap() {
    try {
      firebaseUser.bindStream(FirebaseAuth.instance.authStateChanges());
      _googleSignIn = GoogleSignIn(scopes: const ['email', 'profile']);
      isInitialized.value = true;
    } catch (_) {
      isInitialized.value = false;
    }
  }

  Future<AuthResult> signInWithGoogle() async {
    if (!isInitialized.value || _googleSignIn == null) {
      return const AuthResult(
        success: false,
        errorMessage:
        'Firebase belum dikonfigurasi. Tambahkan google-services.json ke android/app/ lalu build ulang.',
      );
    }

    isLoading.value = true;
    try {
      final googleUser = await _googleSignIn!.signIn();
      if (googleUser == null) {
        // User closed the account picker.
        isLoading.value = false;
        return const AuthResult(success: false, errorMessage: 'Login dibatalkan');
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      isLoading.value = false;
      return AuthResult(success: true, user: userCredential.user);
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      return AuthResult(success: false, errorMessage: e.message ?? 'Gagal login dengan Google');
    } catch (e) {
      isLoading.value = false;
      final raw = e.toString();
      if (raw.contains('ApiException: 10')) {
        return const AuthResult(
          success: false,
          errorMessage:
          'Login Google belum bisa dipakai di build ini: SHA-1 keystore belum terdaftar di Firebase Console. Tambahkan SHA-1 lalu download ulang google-services.json.',
        );
      }
      return AuthResult(success: false, errorMessage: 'Terjadi kesalahan: $raw');
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn?.signOut();
    } catch (_) {
    }
    try {
      await FirebaseAuth.instance.signOut();
    } catch (_) {
    }
  }

  /// Hapus akun Firebase user secara permanen. Firebase mewajibkan
  /// re-autentikasi baru-baru ini buat operasi sensitif kayak ini —
  /// kalau sesi login udah lama, kita re-auth via Google dulu sebelum
  /// hapus, baru signOut abis berhasil.
  Future<AuthResult> deleteAccount() async {
    final user = firebaseUser.value;
    if (user == null) {
      return const AuthResult(success: false, errorMessage: 'Belum login');
    }
    try {
      await user.delete();
      await signOut();
      return const AuthResult(success: true);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        try {
          if (_googleSignIn == null) {
            return const AuthResult(
              success: false,
              errorMessage: 'Gagal re-autentikasi. Coba logout lalu login ulang, baru hapus akun lagi.',
            );
          }
          final googleUser = await _googleSignIn!.signIn();
          if (googleUser == null) {
            return const AuthResult(success: false, errorMessage: 'Re-autentikasi dibatalkan');
          }
          final googleAuth = await googleUser.authentication;
          final credential = GoogleAuthProvider.credential(
            accessToken: googleAuth.accessToken,
            idToken: googleAuth.idToken,
          );
          await user.reauthenticateWithCredential(credential);
          await user.delete();
          await signOut();
          return const AuthResult(success: true);
        } catch (reauthError) {
          return AuthResult(
            success: false,
            errorMessage: 'Gagal re-autentikasi: $reauthError',
          );
        }
      }
      return AuthResult(success: false, errorMessage: e.message ?? 'Gagal menghapus akun');
    } catch (e) {
      return AuthResult(success: false, errorMessage: 'Terjadi kesalahan: $e');
    }
  }
}