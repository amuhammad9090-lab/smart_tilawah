import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/quran_screen.dart';
import 'screens/prayer_times_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/notification_screen.dart';
import 'screens/tahsin_learning_screen.dart';
import 'screens/tajwid_learning_screen.dart';
import 'screens/naghom_learning_screen.dart';
import 'screens/setoran_bacaan_screen.dart';
import 'screens/setoran_history_screen.dart';
import 'screens/tahsin_lessons/hijaiyah_lesson.dart';
import 'screens/tahsin_lessons/tanda_baca_lesson.dart';
import 'screens/tahsin_lessons/makhraj_lesson.dart';
import 'screens/tahsin_lessons/tajwid_lesson.dart';
import 'screens/tahsin_lessons/gharib_lesson.dart';
import 'screens/ui_kit_showcase_screen.dart';
import 'services/audio_service.dart';
import 'services/auth_service.dart';
import 'services/schedule_service.dart';
import 'services/setoran_history_service.dart';
import 'services/theme_service.dart';
import 'utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Firebase init
  try {
    await Firebase.initializeApp();
  } catch (e) {
    if (kDebugMode) {
      debugPrint(
          'Firebase init skipped/failed (google-services.json belum ada?): $e');
    }
  }

  // Register app-wide services.
  Get.put(AuthService(), permanent: true);
  Get.put(AudioService(), permanent: true);
  Get.put(SetoranHistoryService(), permanent: true);
  await Get.putAsync(() => ScheduleService().init(), permanent: true);
  await Get.putAsync(() => ThemeService().init(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Smart Tilawah',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeService.to.themeMode.value,
      initialRoute: '/',
      getPages: [
        // Main Navigation Routes
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/onboarding', page: () => const OnboardingScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()),
        GetPage(name: '/quran', page: () => const QuranScreen()),
        GetPage(name: '/sholat', page: () => const PrayerTimesScreen()),
        GetPage(name: '/profil', page: () => const ProfileScreen()),
        GetPage(name: '/pengaturan', page: () => const SettingsScreen()),
        GetPage(name: '/notifikasi', page: () => const NotificationScreen()),

        // Tahsin Routes
        GetPage(name: '/tahsin', page: () => const TahsinLearningScreen()),
        GetPage(
          name: '/tahsin/hijaiyah',
          page: () => const HijaiyahLessonScreen(),
        ),
        GetPage(
          name: '/tahsin/tanda-baca',
          page: () => const TandaBacaLessonScreen(),
        ),
        GetPage(
          name: '/tahsin/makhraj',
          page: () => const MakhrajLessonScreen(),
        ),
        GetPage(
          name: '/tahsin/tajwid',
          page: () => const TajwidLessonScreen(),
        ),
        GetPage(
          name: '/tahsin/gharib',
          page: () => const GharibLessonScreen(),
        ),

        // Tajwid Routes
        GetPage(name: '/tajwid', page: () => const TajwidLearningScreen()),

        // Naghom Routes
        GetPage(name: '/naghom', page: () => const NaghomLearningScreen()),

        // Setoran Routes
        GetPage(name: '/setoran', page: () => const SetoranBacaanScreen()),
        GetPage(
            name: '/riwayat-setoran', page: () => const SetoranHistoryScreen()),

        // Dev-only — preview UI kit baru (lihat Pengaturan > Developer).
        GetPage(name: '/ui-kit', page: () => const UiKitShowcaseScreen()),
      ],
    );
  }
}
