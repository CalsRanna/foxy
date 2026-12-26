import 'package:foxy/feature/game_data/world/entity/player_create_info_action_entity.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

part 'player_create_info_action_repository.g.dart';

@FoxyRepository(linkKey: ['race', 'class_'])
class PlayerCreateInfoActionRepository
    with RepositoryMixin, _PlayerCreateInfoActionRepositoryMixin {
  @override
  Future<PlayerCreateInfoActionKey> copyPlayerCreateInfoAction(
    PlayerCreateInfoActionKey key,
  ) async {
    throw CopyNotSupportedException(
      'action button index must be explicitly selected within 0..143; add a new record',
    );
  }

  @override
  Future<PlayerCreateInfoActionEntity> createPlayerCreateInfoAction(
    int race,
    int class_,
  ) async => PlayerCreateInfoActionEntity(race: race, class_: class_);

  @override
  Future<List<BriefPlayerCreateInfoActionEntity>>
  getBriefPlayerCreateInfoActions(int race, int class_, {int page = 1}) async {
    var builder = laconic
        .table('$_table as pca')
        .select([
          'pca.race',
          'pca.`class`',
          'pca.button',
          'pca.action',
          'pca.type',
          '${LocalizedTextSql.preferredOrFallback('ds.Name_lang_zhCN', 'ds.Name_lang_enUS')} as spellName',
          localeEnabled
              ? "${LocalizedTextSql.preferredOrFallback('itl.Name', 'it.name')} as itemName"
              : 'it.name as itemName',
        ])
        .leftJoin(
          'foxy.dbc_spell as ds',
          (join) => join.on('pca.action', 'ds.ID').where('pca.type', 0),
        )
        .leftJoin(
          'item_template as it',
          (join) => join.on('pca.action', 'it.entry').where('pca.type', 128),
        );
    if (localeEnabled) {
      builder = builder.leftJoin(
        'item_template_locale as itl',
        (join) => join.on('it.entry', 'itl.ID').where('itl.locale', 'zhCN'),
      );
    }
    final results = await builder
        .where('pca.race', race)
        .where('pca.`class`', class_)
        .orderBy('pca.button')
        .limit(kPageSize)
        .offset((page - 1) * kPageSize)
        .get();
    return results
        .map((row) => BriefPlayerCreateInfoActionEntity.fromJson(row.toMap()))
        .toList();
  }

  @override
  Future<void> _beforeStore(
    PlayerCreateInfoActionEntity playerCreateInfoAction,
  ) async {
    _validateButton(playerCreateInfoAction.button);
  }

  @override
  Future<void> _beforeUpdate(
    PlayerCreateInfoActionKey originalKey,
    PlayerCreateInfoActionEntity playerCreateInfoAction,
  ) async {
    _validateButton(playerCreateInfoAction.button);
  }

  static void _validateButton(int button) {
    if (button < 0 || button > 143) {
      throw const ValidationException(
        'player_create_info_action.button must be between 0 and 143',
      );
    }
  }
}
