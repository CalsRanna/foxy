import 'package:foxy/feature/game_data/spell/entity/skill_race_class_info_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'skill_race_class_info_repository.g.dart';

@FoxyRepository(linkKey: ['skillId'], autoIncrementKey: 'id')
class SkillRaceClassInfoRepository
    with RepositoryMixin, _SkillRaceClassInfoRepositoryMixin {
  Future<int> countAllSkillRaceClassInfos() async {
    return laconic.table(_table).count();
  }

  Future<List<SkillRaceClassInfoEntity>> getSkillRaceClassInfos() async {
    final rows = await laconic.table(_table).orderBy('ID').get();
    return rows
        .map((row) => SkillRaceClassInfoEntity.fromJson(row.toMap()))
        .toList();
  }
}
