# 🌙 Dream Journal — Flutter + Supabase

Aplikasi catatan mimpi harian. Pengguna bisa mencatat judul, cerita, suasana (mood),
tanggal, tag, dan menandai apakah itu mimpi lucid. Semua data disimpan di **1 tabel**
Supabase bernama `dreams`.

## Fitur
- ✅ Create — tambah catatan mimpi baru
- ✅ Read — lihat daftar & detail mimpi
- ✅ Update — edit catatan mimpi
- ✅ Delete — hapus catatan mimpi
- 🎨 Tema gelap "night sky" khas dream journal, dengan mood emoji & badge lucid dream

## Struktur Project
```
dream_journal_app/
├── lib/
│   ├── main.dart                     # entry point + init Supabase
│   ├── models/dream.dart             # model data Dream
│   ├── services/dream_service.dart   # semua query CRUD ke Supabase
│   ├── screens/
│   │   ├── home_screen.dart          # daftar mimpi
│   │   ├── add_edit_dream_screen.dart# form tambah/edit
│   │   └── dream_detail_screen.dart  # detail + hapus
│   ├── widgets/
│   │   ├── dream_card.dart
│   │   └── mood_selector.dart
│   └── utils/constants.dart          # warna tema & konfigurasi Supabase
├── supabase_setup.sql                # script SQL bikin tabel + RLS policy
└── pubspec.yaml
```

## Cara Menjalankan

### 1. Buka project di VS Code
Extract/copy folder `dream_journal_app` lalu buka di VS Code. Pastikan extension
**Flutter** & **Dart** sudah terpasang.

### 2. Buat project Supabase
1. Daftar/login di https://supabase.com
2. Buat project baru (gratis)
3. Buka **SQL Editor**, copy-paste isi file `supabase_setup.sql`, lalu jalankan (Run)
4. Buka **Project Settings > API**, salin:
   - `Project URL`
   - `anon public key`

### 3. Masukkan kredensial Supabase
Edit file `lib/utils/constants.dart`:
```dart
class SupabaseConfig {
  static const String url = 'https://xxxxxxx.supabase.co';
  static const String anonKey = 'eyJhbGciOi...';
}
```

### 4. Install dependency & jalankan
Di terminal VS Code:
```bash
flutter pub get
flutter run
```
Pilih device/emulator yang aktif (Android/iOS/Chrome/Windows/dst).

## Catatan Keamanan
Policy RLS di `supabase_setup.sql` dibuat **terbuka untuk umum** (siapa saja dengan
anon key bisa CRUD) supaya mudah untuk belajar/demo. Untuk aplikasi produksi nyata,
tambahkan Supabase Auth dan ubah policy agar setiap user hanya bisa mengakses data
miliknya sendiri — contoh sudah disiapkan (dikomentari) di bagian bawah file SQL.

## Alternatif Backend: Firebase
Project ini dibuat dengan Supabase, tapi kalau kamu mau pindah ke Firebase (Firestore)
alih-alih Supabase, beri tahu saya — strukturnya mirip, hanya `dream_service.dart`
dan `main.dart` yang perlu diganti ke `cloud_firestore` & `firebase_core`.
