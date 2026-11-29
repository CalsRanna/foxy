import 'package:foxy_annotation/entity_annotations.dart';

part 'trainer_locale_entity.g.dart';

@FoxyBriefEntity()
@FoxyFullEntity(table: 'trainer_locale')
class TrainerLocaleEntity with _TrainerLocaleEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('Id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFullField('locale', key: true)
  final String locale;

  @FoxyBriefField()
  @FoxyFullField('Greeting_lang')
  final String greetingLang;

  @FoxyBriefField()
  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const TrainerLocaleEntity({
    this.id = 0,
    this.locale = '',
    this.greetingLang = '',
    this.verifiedBuild = 0,
  });

  factory TrainerLocaleEntity.fromJson(Map<String, dynamic> json) =>
      _TrainerLocaleEntityMixin.fromJson(json);
}
