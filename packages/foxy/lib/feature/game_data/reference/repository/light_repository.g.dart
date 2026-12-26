// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'light_repository.dart';

final class LightFilter {
  final int id;
  final String map;

  const LightFilter({this.id = 0, this.map = ''});

  factory LightFilter.fromJson(Map<String, dynamic> json) {
    return LightFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      map: json['map']?.toString() ?? '',
    );
  }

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
