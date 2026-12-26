// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sound_provider_preferences_repository.dart';

final class SoundProviderPreferencesFilter {
  final int id;
  final String description;

  const SoundProviderPreferencesFilter({this.id = 0, this.description = ''});

  factory SoundProviderPreferencesFilter.fromJson(Map<String, dynamic> json) {
    return SoundProviderPreferencesFilter(
      id: (json['id'] as num?)?.toInt() ?? 0,
      description: json['description']?.toString() ?? '',
    );
  }

  SoundProviderPreferencesFilter copyWith({int? id, String? description}) {
    return SoundProviderPreferencesFilter(
      id: id ?? this.id,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'description': description};
  }
}

mixin _SoundProviderPreferencesRepositoryMixin on RepositoryMixin {
  String get _table => 'foxy.dbc_sound_provider_preferences';
}
