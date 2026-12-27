import 'package:foxy/feature/game_data/world/entity/area_trigger_teleport_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'area_trigger_teleport_repository.g.dart';

@FoxyRepository(linkKey: ['id'], retryOnDuplicate: false)
class AreaTriggerTeleportRepository
    with RepositoryMixin, _AreaTriggerTeleportRepositoryMixin {
  Future<AreaTriggerTeleportEntity> createAreaTriggerTeleport(int id) async =>
      AreaTriggerTeleportEntity(id: id);

  @override
  Future<void> _beforeStore(AreaTriggerTeleportEntity areaTriggerTeleport) =>
      _validate(areaTriggerTeleport);

  @override
  Future<void> _beforeUpdate(
    int originalKey,
    AreaTriggerTeleportEntity areaTriggerTeleport,
  ) => _validate(areaTriggerTeleport, originalKey);

  Future<void> _validate(
    AreaTriggerTeleportEntity areaTriggerTeleport, [
    int? originalKey,
  ]) async {
    if (areaTriggerTeleport.targetPositionX == 0 &&
        areaTriggerTeleport.targetPositionY == 0 &&
        areaTriggerTeleport.targetPositionZ == 0) {
      throw const ValidationException('Empty teleport destination');
    }
    if (areaTriggerTeleport.id == originalKey) return;
    if (await laconic
            .table('areatrigger')
            .where('entry', areaTriggerTeleport.id)
            .count() ==
        0) {
      throw const ValidationException('Area trigger not found');
    }
  }
}
