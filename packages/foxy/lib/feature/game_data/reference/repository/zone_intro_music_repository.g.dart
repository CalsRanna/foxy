// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zone_intro_music_repository.dart';

final class ZoneIntroMusicFilter {
  final int id;
  final String name;

  const ZoneIntroMusicFilter({this.id = 0, this.name = ''});

  factory ZoneIntroMusicFilter.fromJson(Map<String, dynamic> json) {
    return ZoneIntroMusicFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  ZoneIntroMusicFilter copyWith({int? id, String? name}) {
    return ZoneIntroMusicFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _ZoneIntroMusicRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_zone_intro_music_table';
}
