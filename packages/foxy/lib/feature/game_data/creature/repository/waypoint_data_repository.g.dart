// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waypoint_data_repository.dart';

final class WaypointDataFilter {
  final int id;

  const WaypointDataFilter({this.id = 0});

  factory WaypointDataFilter.fromJson(Map<String, dynamic> json) {
    return WaypointDataFilter(id: (json['id'] as num?)?.toInt() ?? 0);
  }

  WaypointDataFilter copyWith({int? id}) {
    return WaypointDataFilter(id: id ?? this.id);
  }

  Map<String, dynamic> toJson() {
    return {'id': id};
  }
}
