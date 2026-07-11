class Dream {
  final String? id;
  final String title;
  final String description;
  final String mood;
  final DateTime dreamDate;
  final bool isLucid;
  final List<String> tags;
  final DateTime? createdAt;

  Dream({
    this.id,
    required this.title,
    required this.description,
    required this.mood,
    required this.dreamDate,
    required this.isLucid,
    required this.tags,
    this.createdAt,
  });

  /// Membuat objek Dream dari baris data Supabase (Map<String, dynamic>).
  factory Dream.fromMap(Map<String, dynamic> map) {
    return Dream(
      id: map['id'] as String?,
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      mood: map['mood'] as String? ?? 'Aneh',
      dreamDate: DateTime.parse(map['dream_date'] as String),
      isLucid: map['is_lucid'] as bool? ?? false,
      tags: (map['tags'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
    );
  }

  /// Mengubah objek Dream menjadi Map untuk dikirim ke Supabase.
  /// (tidak menyertakan id & created_at karena di-generate otomatis oleh DB)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'mood': mood,
      'dream_date': dreamDate.toIso8601String().split('T').first,
      'is_lucid': isLucid,
      'tags': tags,
    };
  }

  Dream copyWith({
    String? id,
    String? title,
    String? description,
    String? mood,
    DateTime? dreamDate,
    bool? isLucid,
    List<String>? tags,
  }) {
    return Dream(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      mood: mood ?? this.mood,
      dreamDate: dreamDate ?? this.dreamDate,
      isLucid: isLucid ?? this.isLucid,
      tags: tags ?? this.tags,
      createdAt: createdAt,
    );
  }
}
