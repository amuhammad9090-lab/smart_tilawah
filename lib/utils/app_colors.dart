import 'package:flutter/material.dart';
import 'theme.dart';

class AppColors {
  AppColors._();

  // Color families — ditarik dari palet "Referensi UI Smart Tilawah"
  // (Lavender/Mint/Cream + ikon kontras) biar modul belajar konsisten
  // sama chip/badge/ilustrasi di seluruh app.
  static const Color indigoBg = AppTheme.lavender;
  static const Color indigoIcon = Color(0xFF6D5AE0);

  static const Color tealBg = AppTheme.mint;
  static const Color tealIcon = Color(0xFF2E8B6F);

  static const Color orangeSoftBg = AppTheme.cream;
  static const Color orangeSoftIcon = Color(0xFFB5762E);

  static const Color brownBg = Color(0xFFF8DCC8);
  static const Color brownIcon = Color(0xFFB5652E);

  // Alias semantik per-modul belajar.
  static const Color hijaiyahBg = indigoBg;
  static const Color hijaiyahIcon = indigoIcon;

  static const Color tahsinBg = tealBg;
  static const Color tahsinIcon = tealIcon;

  static const Color tajwidBg = orangeSoftBg;
  static const Color tajwidIcon = orangeSoftIcon;

  static const Color naghomBg = indigoBg;
  static const Color naghomIcon = AppTheme.primaryNavy;

  static const Color setoranBg = brownBg;
  static const Color setoranIcon = brownIcon;

  static const Color murojaahBg = AppTheme.lightAccent;
  static const Color murojaahIcon = AppTheme.primaryNavy;

  // Icon statistik di Achievement Card (Learning Screen): Materi /
  // Murajaah / Setor ayat.
  static const Color statMateriIcon = Color(0xFF7C9CF0);
  static const Color statMurajaahIcon = Color(0xFF5FD3C4);
  static const Color statSetoranIcon = Color(0xFFE0A85F);

  // Gradient "Setoran"
  static const Color setoranSkyBlue = Color(0xFF5AA4D0);
  static const List<Color> setoranGradient = [AppTheme.secondaryOrange, setoranSkyBlue];

  // Splash screen
  static const Color splashBackground = Color(0xFF0A1420);
  static const List<Color> splashGradient = [Color(0xFF16294A), Color(0xFF060D16)];
  static const Color splashGold = Color(0xFFF2C572);
  static const Color splashGoldGlow = Color(0x33F2C572);
  static const Color splashSilhouetteFill = Color(0xFF1B2E4A);
  static const Color splashSilhouetteGlow = Color(0xFF3E6FA8);

  // Login & Onboarding
  static const Color authBackground = Color(0xFFF7F9FC);
  static const Color authGold = Color(0xFFC98A2C);

  // Warna resmi brand Google buat tombol "Sign in with Google"
  static const Color googleBlue = Color(0xFF4285F4);
}
