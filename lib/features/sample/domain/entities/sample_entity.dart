import 'package:equatable/equatable.dart';

/// Domain entity for Sample
/// Pure business logic model, independent of data sources
class SampleEntity extends Equatable {

  const SampleEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, title, description, createdAt];

  @override
  String toString() {
    return 'SampleEntity(id: $id, title: $title, description: $description, createdAt: $createdAt)';
  }
}
