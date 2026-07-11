import 'package:flutter/material.dart';

/// =======================================================
/// KONFIGURASI SUPABASE
/// Ganti dua nilai di bawah ini dengan kredensial project
/// Supabase kamu sendiri (Project Settings > API).
/// =======================================================
class SupabaseConfig {
  static const String url = 'https://wcwvfmpzpsbbwugjejcz.supabase.co';
  static const String anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Indjd3ZmbXB6cHNiYnd1Z2plamN6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM3MjMzNDUsImV4cCI6MjA5OTI5OTM0NX0.SobTnx7y_QBJuAhFPHgGviHpTBqcs9ZYMRqcUSVTQwc';
}

/// =======================================================
/// PALET WARNA TEMA "NIGHT SKY" UNTUK DREAM JOURNAL
/// =======================================================
class AppColors {
  static const Color background = Color(0xFF0F0B25);
  static const Color surface = Color(0xFF1A1440);
  static const Color surfaceLight = Color(0xFF241C55);
  static const Color primary = Color(0xFF8B7CF6);
  static const Color primaryLight = Color(0xFFB5A8FF);
  static const Color accentGold = Color(0xFFF5C56B);
  static const Color textPrimary = Color(0xFFF3F1FF);
  static const Color textSecondary = Color(0xFFAFA6D9);
  static const Color danger = Color(0xFFFF6B81);

  static const LinearGradient nightGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF120C33), Color(0xFF1E1652), Color(0xFF0F0B25)],
  );
}

/// Daftar mood mimpi yang bisa dipilih pengguna beserta emoji-nya.
const Map<String, String> dreamMoods = {
  'Senang': '😄',
  'Sedih': '😢',
  'Takut': '😱',
  'Bingung': '😵‍💫',
  'Damai': '😌',
  'Aneh': '🌀',
};
