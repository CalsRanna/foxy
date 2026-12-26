// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sound_ambience_repository.dart';

final class SoundAmbienceFilter {
  final int id;

  const SoundAmbienceFilter({this.id = 0});

  factory SoundAmbienceFilter.fromJson(Map<String, dynamic> json) {
    return SoundAmbienceFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  SoundAmbienceFilter copyWith({int? id}) {
    return SoundAmbienceFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _SoundAmbienceRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_sound_ambience';
}
