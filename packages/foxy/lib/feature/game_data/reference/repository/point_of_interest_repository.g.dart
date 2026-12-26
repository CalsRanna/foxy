// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_of_interest_repository.dart';

final class PointOfInterestFilter {
  final int id;
  final String name;

  const PointOfInterestFilter({this.id = 0, this.name = ''});

  factory PointOfInterestFilter.fromJson(Map<String, dynamic> json) {
    return PointOfInterestFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
    );
  }

  PointOfInterestFilter copyWith({int? id, String? name}) {
    return PointOfInterestFilter(id: id ?? this.id, name: name ?? this.name);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

mixin _PointOfInterestRepositoryMixin on RepositoryMixin {
  String get _table => 'points_of_interest';
}
