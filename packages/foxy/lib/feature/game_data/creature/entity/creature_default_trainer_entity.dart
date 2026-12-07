import 'package:foxy_annotation/foxy_annotation.dart';

part 'creature_default_trainer_entity.g.dart';

/// Creature default trainer mapping — maps to the creature_default_trainer
/// table.

@FoxyFullEntity()
class CreatureDefaultTrainerEntity with _CreatureDefaultTrainerEntityMixin {
  @FoxyFieldMeaning.reference('生物', table: 'creature_template', column: 'entry')
  @FoxyFullField('CreatureId', key: true)
  final int creatureId;

  @FoxyFieldMeaning.reference('训练师', table: 'trainer', column: 'Id')
  @FoxyFullField('TrainerId')
  final int trainerId;

  const CreatureDefaultTrainerEntity({this.creatureId = 0, this.trainerId = 0});

  factory CreatureDefaultTrainerEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureDefaultTrainerEntityMixin.fromJson(json);
}
