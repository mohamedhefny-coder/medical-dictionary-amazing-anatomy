import 'package:collection/collection.dart';

class MedicalTerm {
  const MedicalTerm({
    required this.id,
    required this.termEn,
    this.termAr,
    this.definitionEn,
    this.definitionAr,
    this.category,
    this.tags = const [],
    this.audioUrl,
    this.imageUrl,
    this.createdAt,
  });

  final int id;
  final String termEn;
  final String? termAr;
  final String? definitionEn;
  final String? definitionAr;
  final String? category;
  final List<String> tags;
  final String? audioUrl;
  final String? imageUrl;
  final DateTime? createdAt;

  String get displayTerm => termAr != null && termAr!.isNotEmpty ? termAr! : termEn;

  String get primaryDefinition =>
      definitionAr?.isNotEmpty == true ? definitionAr! : (definitionEn ?? '');

  bool get hasMedia => (audioUrl?.isNotEmpty == true) || (imageUrl?.isNotEmpty == true);

  factory MedicalTerm.fromJson(Map<String, dynamic> json) {
    return MedicalTerm(
      id: json['id'] as int,
      termEn: (json['term_en'] as String?)?.trim() ?? '',
      termAr: (json['term_ar'] as String?)?.trim(),
      definitionEn: (json['definition_en'] as String?)?.trim(),
      definitionAr: (json['definition_ar'] as String?)?.trim(),
      category: (json['category'] as String?)?.trim(),
      tags: _parseTags(json['tags']),
      audioUrl: (json['audio_url'] as String?)?.trim(),
      imageUrl: (json['image_url'] as String?)?.trim(),
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'term_en': termEn,
      'term_ar': termAr,
      'definition_en': definitionEn,
      'definition_ar': definitionAr,
      'category': category,
      'tags': tags,
      'audio_url': audioUrl,
      'image_url': imageUrl,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  MedicalTerm copyWith({
    int? id,
    String? termEn,
    String? termAr,
    String? definitionEn,
    String? definitionAr,
    String? category,
    List<String>? tags,
    String? audioUrl,
    String? imageUrl,
    DateTime? createdAt,
  }) {
    return MedicalTerm(
      id: id ?? this.id,
      termEn: termEn ?? this.termEn,
      termAr: termAr ?? this.termAr,
      definitionEn: definitionEn ?? this.definitionEn,
      definitionAr: definitionAr ?? this.definitionAr,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      audioUrl: audioUrl ?? this.audioUrl,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static List<String> _parseTags(dynamic raw) {
    if (raw == null) {
      return const [];
    }
    if (raw is List) {
      return raw.map((tag) => tag.toString()).whereNotNull().toList();
    }
    if (raw is String && raw.isNotEmpty) {
      return raw.split(',').map((tag) => tag.trim()).where((tag) => tag.isNotEmpty).toList();
    }
    return const [];
  }
}
