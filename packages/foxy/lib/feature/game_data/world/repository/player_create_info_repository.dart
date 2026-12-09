import 'package:foxy/feature/game_data/world/entity/player_create_info_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'player_create_info_repository.g.dart';

@FoxyRepository()
@FoxyFilter.integer('race')
@FoxyFilter.integer('class_')
class PlayerCreateInfoRepository
    with RepositoryMixin, _PlayerCreateInfoRepositoryMixin {
  // The generated query layer inlines the table-name literal (mixins cannot
  // access class statics); this only serves as a contract check.

  @override
  Future<PlayerCreateInfoKey> copyPlayerCreateInfo(PlayerCreateInfoKey key) {
    throw CopyNotSupportedException(
      'player create info uses race/class semantic keys; add a valid combination',
    );
  }

  @override
  Future<PlayerCreateInfoEntity> createPlayerCreateInfo() async {
    return const PlayerCreateInfoEntity();
  }
}
