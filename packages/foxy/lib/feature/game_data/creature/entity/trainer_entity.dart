import 'package:foxy/feature/game_data/creature/semantics/trainer_field_semantics.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

part 'trainer_entity.g.dart';

@FoxyBriefEntity()
@FoxyBriefField.text('localeGreeting')
@FoxyBriefField.text('requirementSpellName')
@FoxyFullEntity(table: 'trainer')
class TrainerEntity with _TrainerEntityMixin {
  @FoxyBriefField()
  @FoxyFullField('Id', key: true)
  final int id;

  @FoxyBriefField()
  @FoxyFieldMeaning.enumValues(
    FoxyDefaults.metadataTrainerType,
    values: TrainerConstants.trainerTypeOptions,
  )
  @FoxyFullField('Type')
  final int type;

  @FoxyBriefField()
  @FoxyFieldMeaning.conditional(
    FoxyDefaults.metadataTrainerRequirement,
    dependsOn: ['type', 'requirement'],
    branches: TrainerFieldSemantics.requirement,
  )
  @FoxyFullField('Requirement')
  final int requirement;

  @FoxyBriefField()
  @FoxyFullField('Greeting')
  final String greeting;

  @FoxyFullField('VerifiedBuild')
  final int verifiedBuild;

  const TrainerEntity({
    this.id = 0,
    this.type = 2,
    this.requirement = 0,
    this.greeting = '',
    this.verifiedBuild = 0,
  });

  factory TrainerEntity.fromJson(Map<String, dynamic> json) =>
      _TrainerEntityMixin.fromJson(json);
}

extension BriefTrainerEntityDisplay on BriefTrainerEntity {
  String get displayGreeting =>
      localeGreeting.isNotEmpty ? localeGreeting : greeting;

  String get displayRequirement => displayRequirementFor(FoxyTexts.chinese);

  String get typeLabel =>
      TrainerConstants.trainerTypeOptions[type] ?? type.toString();

  String displayRequirementFor(FoxyTexts texts) {
    if (type == 2 && requirement > 0 && requirementSpellName.isNotEmpty) {
      return requirementSpellName;
    }
    return texts.definition(
      TrainerConstants.requirementValueLabel(type, requirement),
    );
  }
}
