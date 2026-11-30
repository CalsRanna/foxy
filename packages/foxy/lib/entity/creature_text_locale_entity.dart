import 'package:foxy_annotation/entity_annotations.dart';

part 'creature_text_locale_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity()
class CreatureTextLocaleEntity with _CreatureTextLocaleEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('CreatureID', key: true)
  final int creatureId;

  @FoxyBriefField()
  @FoxyFullField('GroupID', key: true)
  final int groupId;

  @FoxyBriefField()
  @FoxyFullField('ID', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('Locale', key: true)
  final String locale;

  @FoxyBriefField()
  @FoxyFullField('Text')
  final String text;

  const CreatureTextLocaleEntity({
    this.creatureId = 0,
    this.groupId = 0,
    this.id = 0,
    this.locale = '',
    this.text = '',
  });

  factory CreatureTextLocaleEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureTextLocaleEntityMixin.fromJson(json);
}
