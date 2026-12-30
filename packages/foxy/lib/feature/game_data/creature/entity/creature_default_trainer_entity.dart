import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

part 'creature_default_trainer_entity.g.dart';

/// Creature default trainer mapping — maps to the creature_default_trainer
/// table.

@FoxyFullEntity()
class CreatureDefaultTrainerEntity with _CreatureDefaultTrainerEntityMixin {
  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.creatureDefaultTrainerCreatureId,
    table: 'creature_template',
    column: 'entry',
  )
  @FoxyFullField('CreatureId', key: true)
  final int creatureId;

  @FoxyFieldMeaning.reference(
    FoxyMetadataMessages.menuTrainerTitle,
    table: 'trainer',
    column: 'Id',
  )
  @FoxyFullField('TrainerId')
  final int trainerId;

  const CreatureDefaultTrainerEntity({this.creatureId = 0, this.trainerId = 0});

  factory CreatureDefaultTrainerEntity.fromJson(Map<String, dynamic> json) =>
      _CreatureDefaultTrainerEntityMixin.fromJson(json);
}
