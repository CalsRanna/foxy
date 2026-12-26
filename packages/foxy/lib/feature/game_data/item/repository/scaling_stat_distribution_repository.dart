import 'package:foxy/feature/game_data/item/entity/scaling_stat_distribution_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'scaling_stat_distribution_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('id')
class ScalingStatDistributionRepository
    with RepositoryMixin, _ScalingStatDistributionRepositoryMixin {
  @override
  Future<int> copyScalingStatDistribution(int key) async {
    final source = await getScalingStatDistribution(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(id: await _getNextId());
    return storeScalingStatDistribution(copied);
  }

  @override
  Future<ScalingStatDistributionEntity> createScalingStatDistribution() async {
    return ScalingStatDistributionEntity(id: await _getNextId());
  }

  Future<int> _getNextId() async {
    final id = await nextMaxPlusOne(_table, 'ID');
    if (id > 32767) {
      throw IdExhaustedException(
        'ScalingStatDistribution ID exceeds the range referenceable by item templates',
      );
    }
    return id;
  }
}
