import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/schedule_module.dart';
import '../utils/schedule_modules.dart';

/// Nyimpen modul mana aja yang lagi aktif ditampilin di "Jadwal Hari Ini"
/// (Home), sesuai kustomisasi user.
///
/// Default (belum pernah diubah): semua modul aktif. Setelah user toggle
/// lewat ikon edit, pilihan disimpan permanen ke local storage
/// (shared_preferences) sampai diubah lagi manual — gak reset otomatis
/// per hari.
class ScheduleService extends GetxService {
  static ScheduleService get to => Get.find();

  static const _prefsKey = 'active_schedule_modules';

  final RxList<String> activeModuleIds = <String>[].obs;

  Future<ScheduleService> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey);
    if (saved == null) {
      // Belum pernah di-set user -> default semua modul aktif.
      activeModuleIds.assignAll(ScheduleModules.all.map((m) => m.id));
    } else {
      // Jaga-jaga kalau ada id lama yang udah gak ada di katalog.
      final validIds = ScheduleModules.all.map((m) => m.id).toSet();
      activeModuleIds.assignAll(saved.where(validIds.contains));
    }
    return this;
  }

  bool isActive(String id) => activeModuleIds.contains(id);

  Future<void> toggle(String id) async {
    if (activeModuleIds.contains(id)) {
      activeModuleIds.remove(id);
    } else {
      activeModuleIds.add(id);
      // Balikin ke urutan katalog biar tampilan konsisten, bukan urutan
      // sesuai kapan user nge-tap toggle-nya.
      final order = ScheduleModules.all.map((m) => m.id).toList();
      activeModuleIds.sort(
        (a, b) => order.indexOf(a).compareTo(order.indexOf(b)),
      );
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, activeModuleIds.toList());
  }

  /// Modul yang aktif, sudah dalam urutan katalog.
  List<ScheduleModule> get activeModules => ScheduleModules.all
      .where((m) => activeModuleIds.contains(m.id))
      .toList();
}
