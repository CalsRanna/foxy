import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';

extension QuestTitleQuery on QueryBuilder {
  QueryBuilder withQuestTitle(
    String questColumn, {
    required bool localeEnabled,
  }) {
    leftJoin('quest_template as qt', (join) => join.on(questColumn, 'qt.ID'));
    if (!localeEnabled) return addSelect(['qt.LogTitle as questTitle']);

    return leftJoin(
      'quest_template_locale as qtl',
      (join) => join.on('qt.ID', 'qtl.ID').where('qtl.locale', 'zhCN'),
    ).addSelect([
      '${LocalizedTextSql.preferredOrFallback('qtl.Title', 'qt.LogTitle')} as questTitle',
    ]);
  }
}
