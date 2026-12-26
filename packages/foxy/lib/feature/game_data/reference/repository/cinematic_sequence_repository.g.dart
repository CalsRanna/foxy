// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cinematic_sequence_repository.dart';

final class CinematicSequenceFilter {
  final int id;

  const CinematicSequenceFilter({this.id = 0});

  factory CinematicSequenceFilter.fromJson(Map<String, dynamic> json) {
    return CinematicSequenceFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  CinematicSequenceFilter copyWith({int? id}) {
    return CinematicSequenceFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _CinematicSequenceRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_cinematic_sequences';
}
