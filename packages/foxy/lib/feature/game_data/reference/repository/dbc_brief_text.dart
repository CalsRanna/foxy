import 'package:foxy_core/foxy_core.dart';

extension DbcBriefText on DbcLocaleFieldDefinition {
  /// Only brief DTOs use the zhCN key for display. Full rows keep both slots.
  String get briefTextSql {
    final zhCN = columnFor(DbcLocale.zhCN);
    final enUS = columnFor(DbcLocale.enUS);
    final fallback = LocalizedTextSql.preferredOrFallback(enUS, "''");
    return '${LocalizedTextSql.preferredOrFallback(zhCN, fallback)} as $zhCN';
  }

  List<String> get searchColumns => [
    columnFor(DbcLocale.zhCN),
    columnFor(DbcLocale.enUS),
  ];
}
