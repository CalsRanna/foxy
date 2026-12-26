// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zone_music_repository.dart';

final class ZoneMusicFilter {
  final int id;
  final String name;

  const ZoneMusicFilter({this.id = 0, this.name = ''});

  factory ZoneMusicFilter.fromJson(Map<String, dynamic> json) {
    return ZoneMusicFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  ZoneMusicFilter copyWith({int? id, String? name}) {
    return ZoneMusicFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _ZoneMusicRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_zone_music';
}
