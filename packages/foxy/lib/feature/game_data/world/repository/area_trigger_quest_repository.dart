import 'package:foxy/feature/game_data/world/entity/area_trigger_quest_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'area_trigger_quest_repository.g.dart';

@FoxyRepository(linkKey: ['id'], retryOnDuplicate: false)
class AreaTriggerQuestRepository
    with RepositoryMixin, _AreaTriggerQuestRepositoryMixin {
  Future<AreaTriggerQuestEntity> createAreaTriggerQuest(int id) async =>
      AreaTriggerQuestEntity(id: id);

  @override
  Future<void> _beforeStore(AreaTriggerQuestEntity areaTriggerQuest) =>
      _validate(areaTriggerQuest);

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    AreaTriggerQuestEntity areaTriggerQuest,
  ) => _validate(areaTriggerQuest, originalKey);

  Future<void> _validate(
    AreaTriggerQuestEntity areaTriggerQuest, [
    int? originalKey,
  ]) async {
    if (areaTriggerQuest.quest <= 0) {
      throw const ValidationException('Invalid quest ID');
    }
    if (areaTriggerQuest.id == originalKey) return;
    if (await laconic
            .table('areatrigger')
            .where('entry', areaTriggerQuest.id)
            .count() ==
        0) {
      throw const ValidationException('Area trigger not found');
    }
  }
}
