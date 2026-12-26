import 'package:foxy/feature/game_data/world/entity/pool_template_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'pool_template_repository.g.dart';

@FoxyRepository(listQuery: true)
@FoxyFilter.integer('entry')
@FoxyFilter.text('description')
class PoolTemplateRepository
    with RepositoryMixin, _PoolTemplateRepositoryMixin {
  @override
  Future<int> copyPoolTemplate(int key) async {
    final source = await getPoolTemplate(key);
    if (source == null) {
      throw const RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(
      entry: await nextMaxPlusOne(_table, 'entry'),
    );
    return storePoolTemplate(copied);
  }

  @override
  Future<PoolTemplateEntity> createPoolTemplate() async {
    return PoolTemplateEntity(
      entry: await nextMaxPlusOne(_table, 'entry'),
      maxLimit: 1,
    );
  }
}
