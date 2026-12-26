// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'taxi_path_repository.dart';

final class TaxiPathFilter {
  final int id;

  const TaxiPathFilter({this.id = 0});

  factory TaxiPathFilter.fromJson(Map<String, dynamic> json) {
    return TaxiPathFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  TaxiPathFilter copyWith({int? id}) {
    return TaxiPathFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _TaxiPathRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_taxi_path';
}
