// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_repository.dart';

final class VehicleFilter {
  final int id;

  const VehicleFilter({this.id = 0});

  factory VehicleFilter.fromJson(Map<String, dynamic> json) {
    return VehicleFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  VehicleFilter copyWith({int? id}) {
    return VehicleFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}

mixin _VehicleRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_vehicle';
}
