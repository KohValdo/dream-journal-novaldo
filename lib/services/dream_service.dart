import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/dream.dart';

/// Semua operasi CRUD ke tabel `dreams` di Supabase dikumpulkan di sini
/// supaya UI (screens) tidak perlu tahu detail query.
class DreamService {
  final SupabaseClient _client = Supabase.instance.client;
  static const String _table = 'dreams';

  /// Ambil semua mimpi, diurutkan dari tanggal mimpi terbaru.
  Future<List<Dream>> getDreams() async {
    final data = await _client
        .from(_table)
        .select()
        .order('dream_date', ascending: false);

    return (data as List)
        .map((row) => Dream.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  /// Tambah mimpi baru.
  Future<void> addDream(Dream dream) async {
    await _client.from(_table).insert(dream.toMap());
  }

  /// Perbarui mimpi yang sudah ada (berdasarkan id).
  Future<void> updateDream(Dream dream) async {
    if (dream.id == null) return;
    await _client.from(_table).update(dream.toMap()).eq('id', dream.id!);
  }

  /// Hapus mimpi berdasarkan id.
  Future<void> deleteDream(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }
}
