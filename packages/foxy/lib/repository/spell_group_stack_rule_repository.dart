import 'package:foxy/entity/spell_group_stack_rule_entity.dart';
import 'package:foxy/infrastructure/database/mysql_error_util.dart';
import 'package:foxy/infrastructure/database/parse_util.dart';
import 'package:foxy/repository/repository_mixin.dart';
import 'package:foxy_annotation/repository_annotations.dart';
import 'package:laconic/laconic.dart';

part 'spell_group_stack_rule_repository.g.dart';

@FoxyRepository()
@FoxyFilter.text('groupId')
@FoxyFilter.text('description')
class SpellGroupStackRuleRepository
    with RepositoryMixin, _SpellGroupStackRuleRepositoryMixin {
  @override
  Future<int> copySpellGroupStackRule(int key) async {
    final source = await getSpellGroupStackRule(key);
    if (source == null) {
      throw RecordNotFoundException('record not found');
    }
    final copied = source.copyWith(
      groupId: await nextMaxPlusOne(_table, 'group_id'),
    );
    await storeSpellGroupStackRule(copied);
    return copied.groupId;
  }

  @override
  Future<SpellGroupStackRuleEntity> createSpellGroupStackRule() async {
    return SpellGroupStackRuleEntity(
      groupId: await nextMaxPlusOne(_table, 'group_id'),
    );
  }

  @override
  QueryBuilder _applyFilter(
    QueryBuilder builder,
    SpellGroupStackRuleFilter? filter,
  ) {
    if (filter == null) return builder;
    if (filter.groupId.isNotEmpty) {
      builder = builder.where('group_id', int.tryParse(filter.groupId) ?? 0);
    }
    if (filter.description.isNotEmpty) {
      builder = builder.where(
        'description',
        '%${ParseUtil.escapeLike(filter.description)}%',
        comparator: 'like',
      );
    }
    return builder;
  }
}
