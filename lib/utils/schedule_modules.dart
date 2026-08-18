import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/schedule_module.dart';
import '../screens/quran_screen.dart';
import '../screens/setoran_bacaan_screen.dart';
import '../screens/tahsin_learning_screen.dart';
import '../screens/tajwid_learning_screen.dart';
import '../screens/naghom_learning_screen.dart';
import 'app_colors.dart';

/// Katalog modul belajar di "Jadwal Hari Ini" pada Home — mengikuti alur
/// pembelajaran baru: Materi Tahsin -> Materi Tajwid -> Naghom Qur'an ->
/// Setoran Bacaan Tahsin (AI), plus Murojaah. Tiap item nge-tap langsung
/// ke halaman hub modulnya masing-masing (bukan lagi ke 1 pelajaran
/// spesifik), biar konsisten sama struktur di tab Belajar.
///
/// Warna tiap modul (iconBg/iconColor) diambil dari AppColors, SAMA PERSIS
/// yang dipakai di card "Alur Belajar" & Achievement Card pada Learning
/// Screen — biar modul yang sama warnanya konsisten di mana pun muncul.
///
/// Urutan di list ini = urutan tampil kalau aktif. Kustomisasi cuma
/// toggle on/off (gak ada reorder), jadi urutan selalu ngikut urutan
/// katalog ini.
class ScheduleModules {
  ScheduleModules._();

  static final List<ScheduleModule> all = [
    ScheduleModule(
      id: 'materi_tahsin',
      title: 'Materi Tahsin',
      time: '06.00 - 08.00',
      icon: Icons.menu_book_rounded,
      iconBg: AppColors.tahsinBg,
      iconColor: AppColors.tahsinIcon,
      onTap: () => Get.to(() => const TahsinLearningScreen()),
    ),
    ScheduleModule(
      id: 'materi_tajwid',
      title: 'Materi Tajwid',
      time: '08.30 - 09.30',
      icon: Icons.style_rounded,
      iconBg: AppColors.tajwidBg,
      iconColor: AppColors.tajwidIcon,
      onTap: () => Get.to(() => const TajwidLearningScreen()),
    ),
    ScheduleModule(
      id: 'naghom_quran',
      title: 'Naghom Qur\'an',
      time: '09.30 - 10.00',
      icon: Icons.music_note_rounded,
      iconBg: AppColors.naghomBg,
      iconColor: AppColors.naghomIcon,
      onTap: () => Get.to(() => const NaghomLearningScreen()),
    ),
    ScheduleModule(
      id: 'setoran_bacaan_tahsin',
      title: 'Setoran Bacaan Tahsin',
      time: '10.00 - 11.00',
      icon: Icons.mic_rounded,
      iconBg: AppColors.setoranBg,
      iconColor: AppColors.setoranIcon,
      onTap: () => Get.to(() => const SetoranBacaanScreen()),
    ),
    ScheduleModule(
      id: 'murojaah',
      title: 'Murojaah',
      time: '11.00 - 12.00',
      icon: Icons.replay_rounded,
      iconBg: AppColors.murojaahBg,
      iconColor: AppColors.murojaahIcon,
      onTap: () => Get.to(() => const QuranScreen()),
    ),
  ];
}
