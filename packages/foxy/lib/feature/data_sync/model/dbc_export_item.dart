import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

class DbcExportItem {
  final DbcDefinition definition;
  final int? recordCount;
  final String? _countError;
  final FoxyMessage? countFailure;
  final bool selected;

  const DbcExportItem({
    required this.definition,
    this.recordCount,
    this._countError,
    this.countFailure,
    this.selected = true,
  });

  bool get canSelect => !countFailed;
  String? get countError => countFailure == null
      ? _countError
      : FoxyTexts.chinese.resolve(countFailure!);
  bool get countFailed => _countError != null || countFailure != null;
  String get dbcFileName => definition.fileName;

  String get recordCountLabel => countLabel(FoxyTexts.chinese);

  String get tableName => definition.tableName;

  DbcExportItem copyWith({bool? selected}) {
    return DbcExportItem(
      definition: definition,
      recordCount: recordCount,
      countError: _countError,
      countFailure: countFailure,
      selected: selected ?? this.selected,
    );
  }

  String countLabel(FoxyTexts texts) {
    if (countFailed) {
      return texts.metadata(FoxyDefaults.metadataDbcExportItemCountingFailed);
    }
    final count = recordCount ?? 0;
    if (count == 0) {
      return texts.metadata(FoxyDefaults.metadataDbcExportItemEmptyTable);
    }
    return texts.sync.dbcExportItem.rule('$count');
  }
}
