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
  bool get countFailed => _countError != null || countFailure != null;
  FoxyMessage? get countFailureMessage =>
      countFailure ??
      (_countError == null ? null : FoxyTexts.msg.errors.detail(_countError));
  String get dbcFileName => definition.fileName;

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
      return texts.resolve(
        FoxyConstMessages.metadataDbcExportItemCountingFailed,
      );
    }
    final count = recordCount ?? 0;
    if (count == 0) {
      return texts.resolve(FoxyConstMessages.metadataDbcExportItemEmptyTable);
    }
    return texts.sync.dbcExportItem.rule('$count');
  }
}
