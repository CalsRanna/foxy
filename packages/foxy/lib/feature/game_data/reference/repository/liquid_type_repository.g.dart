// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'liquid_type_repository.dart';

final class LiquidTypeFilter {
  final int id;
  final String name;

  const LiquidTypeFilter({this.id = 0, this.name = ''});

  factory LiquidTypeFilter.fromJson(Map<String, dynamic> json) {
    return LiquidTypeFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  LiquidTypeFilter copyWith({int? id, String? name}) {
    return LiquidTypeFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _LiquidTypeRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_liquid_type';
}
