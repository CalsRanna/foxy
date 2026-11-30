import 'package:foxy_annotation/entity_annotations.dart';

part 'broadcast_text_locale_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity()
class BroadcastTextLocaleEntity with _BroadcastTextLocaleEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('locale', key: true)
  final String locale;

  @FoxyBriefField()
  @FoxyFullField('MaleText')
  final String maleText;

  @FoxyBriefField()
  @FoxyFullField('FemaleText')
  final String femaleText;

  @FoxyBriefField()
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const BroadcastTextLocaleEntity({
    this.id = 0,
    this.locale = '',
    this.maleText = '',
    this.femaleText = '',
    this.verifiedBuild = 0,
  });

  factory BroadcastTextLocaleEntity.fromJson(Map<String, dynamic> json) =>
      _BroadcastTextLocaleEntityMixin.fromJson(json);
}
