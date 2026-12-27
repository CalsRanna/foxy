import 'package:foxy/feature/data_sync/view_model/combined_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_export_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/dbc_import_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/icon_extract_workflow_view_model.dart';
import 'package:foxy/feature/data_sync/view_model/mpq_export_workflow_view_model.dart';
import 'package:get_it/get_it.dart';

/// Shared workflows used by settings, setup and application shortcuts.
final class DataSyncStateViewModel {
  final dbcImport = GetIt.instance.get<DbcImportWorkflowViewModel>();
  final dbcExport = GetIt.instance.get<DbcExportWorkflowViewModel>();
  final mpqExport = GetIt.instance.get<MpqExportWorkflowViewModel>();
  final combinedExport = GetIt.instance.get<CombinedExportWorkflowViewModel>();
  final iconExtract = GetIt.instance.get<IconExtractWorkflowViewModel>();

  bool get isRunning {
    final transferring = isTransferRunning;
    final extracting = iconExtract.isRunning;
    return transferring || extracting;
  }

  bool get isTransferRunning {
    // Read all signals before combining them so a busy workflow never
    // removes the others from the caller's reactive dependencies.
    final importing = dbcImport.isRunning;
    final exporting = dbcExport.isRunning;
    final packing = mpqExport.isRunning;
    final combined = combinedExport.isRunning;
    return importing || exporting || packing || combined;
  }
}
