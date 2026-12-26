// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lock_repository.dart';

final class LockFilter {
  final int id;

  const LockFilter({this.id = 0});

  factory LockFilter.fromJson(Map<String, dynamic> json) {
    return LockFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  LockFilter copyWith({int? id}) {
    return LockFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _LockRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_lock';
}
