import '../../domain/entities/sample_entity.dart';

/// Data Transfer Object for Sample
/// Maps between API JSON and domain entity
class SampleDto {

  const SampleDto({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  /// Create DTO from JSON
  factory SampleDto.fromJson(Map<String, dynamic> json) {
    return SampleDto(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  /// Create DTO from domain entity
  factory SampleDto.fromEntity(SampleEntity entity) {
    return SampleDto(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      createdAt: entity.createdAt,
    );
  }
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;

  /// Convert DTO to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Convert DTO to domain entity
  SampleEntity toEntity() {
    return SampleEntity(
      id: id,
      title: title,
      description: description,
      createdAt: createdAt,
    );
  }
}
