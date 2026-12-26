// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'light_repository.dart';

final class LightFilter {
  final int id;
  final String map;

  const LightFilter({this.id = 0, this.map = ''});

  LightFilter copyWith({int? id, String? map}) {
    return LightFilter(id: id ?? this.id, map: map ?? this.map);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'map': map};
  }
}

mixin _LightRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_light';
}
