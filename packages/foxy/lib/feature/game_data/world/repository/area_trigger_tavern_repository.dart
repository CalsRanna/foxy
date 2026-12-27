import 'package:foxy/feature/game_data/world/entity/area_trigger_tavern_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'area_trigger_tavern_repository.g.dart';

@FoxyRepository(linkKey: ['id'], retryOnDuplicate: false)
class AreaTriggerTavernRepository
    with RepositoryMixin, _AreaTriggerTavernRepositoryMixin {
  Future<AreaTriggerTavernEntity> createAreaTriggerTavern(int id) async =>
      AreaTriggerTavernEntity(id: id);

  @override
  Future<void> _beforeStore(AreaTriggerTavernEntity areaTriggerTavern) async {
    if (await laconic
            .table('areatrigger')
            .where('entry', areaTriggerTavern.id)
            .count() ==
        0) {
      throw const ValidationException('Area trigger not found');
    }
  }

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    AreaTriggerTavernEntity areaTriggerTavern,
  ) async {
    if (areaTriggerTavern.id != originalKey) {
      await _beforeStore(areaTriggerTavern);
    }
  }
}
