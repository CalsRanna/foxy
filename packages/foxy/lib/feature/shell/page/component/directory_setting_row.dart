import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:foxy/feature/shell/view_model/setup_status_view_model.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

export 'package:foxy_core/foxy_core.dart' show DirectoryConfigTarget;

/// Directory-path input and browse form for setup wizard steps 1/2.
class DirectoryPathForm extends StatefulWidget {
  final SetupStatusViewModel vm;
  final DirectoryConfigTarget target;

  const DirectoryPathForm({super.key, required this.vm, required this.target});

  @override
  State<DirectoryPathForm> createState() => DirectoryPathFormState();
}

class DirectoryPathFormState extends State<DirectoryPathForm> {
  final controller = StringFieldController();
  bool _saving = false;

  DirectoryConfigTarget get target => widget.target;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: FoxyTheme.spacingSm,
      children: [
        FoxyDialog.hint(context, target.description),
        FoxyFormItem(
          label: '目录路径',
          child: Row(
            spacing: FoxyTheme.spacingSm,
            children: [
              Expanded(
                child: FoxyStringInput(
                  controller: controller,
                  placeholder: '选择或输入${target.title}路径',
                ),
              ),
              ShadButton.outline(
                size: ShadButtonSize.sm,
                onPressed: _browse,
                child: const Text('浏览'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Clear the previous validation error so none lingers on reopen.
    target.clearError(widget.vm);
    final path = target.pathOf(widget.vm);
    if (path != null) controller.init(path);
  }

  /// Validates and saves the directory config, returning true on success.
  Future<bool> save() async {
    if (_saving) return false;
    _saving = true;
    try {
      return await target.save(context, widget.vm, controller.collect());
    } finally {
      _saving = false;
    }
  }

  Future<void> _browse() async {
    final dir = await getDirectoryPath();
    if (dir == null || !mounted) return;
    controller.init(dir);
  }
}

/// Directory-config item on the settings page: title + description +
/// current path + "Modify" button.
class DirectorySettingRow extends StatefulWidget {
  final SetupStatusViewModel vm;
  final DirectoryConfigTarget target;

  const DirectorySettingRow({
    super.key,
    required this.vm,
    required this.target,
  });

  @override
  State<DirectorySettingRow> createState() => _DirectorySettingRowState();
}

class _DirectorySettingRowState extends State<DirectorySettingRow> {
  bool _selecting = false;

  @override
  Widget build(BuildContext context) {
    final vm = widget.vm;
    final target = widget.target;
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final detailStyle = theme.textTheme.muted.copyWith(
      color: colors.mutedForeground,
      fontSize: FoxyTheme.fontSizeSmall,
    );
    return SignalBuilder(
      builder: (_) {
        final path = target.pathOf(vm);
        final configured = target.configuredOf(vm);
        final missing = path != null && !configured;
        return Row(
          spacing: FoxyTheme.spacingMd,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: FoxyTheme.spacingXs,
                children: [
                  Text(
                    target.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  if (path == null)
                    Text(
                      target == DirectoryConfigTarget.clientDir
                          ? '尚未配置 · 用于提取图标和导出 MPQ 补丁'
                          : '尚未配置 · 用于导入和导出 DBC 文件',
                      style: detailStyle,
                    )
                  else
                    Text(
                      path,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: detailStyle,
                    ),
                  if (missing)
                    Text(
                      '目录不存在，请重新设置。',
                      style: detailStyle.copyWith(color: colors.destructive),
                    ),
                ],
              ),
            ),
            ShadButton.outline(
              size: ShadButtonSize.sm,
              enabled: !_selecting,
              onPressed: _selectDirectory,
              child: Text('浏览目录'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _selectDirectory() async {
    if (_selecting) return;
    setState(() => _selecting = true);
    final vm = widget.vm;
    final target = widget.target;
    try {
      final path = await getDirectoryPath(
        initialDirectory: target.configuredOf(vm) ? target.pathOf(vm) : null,
      );
      if (path == null || !mounted) return;
      await target.save(context, vm, path);
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.error('选择目录失败：${FoxyExceptions.message(error)}');
      }
    } finally {
      if (mounted) setState(() => _selecting = false);
    }
  }
}

/// UI/ViewModel binding helpers for [DirectoryConfigTarget].
extension DirectoryConfigTargetBehavior on DirectoryConfigTarget {
  void clearError(SetupStatusViewModel vm) {
    if (this == DirectoryConfigTarget.clientDir) {
      vm.clientDirError.value = null;
    } else {
      vm.serverDirError.value = null;
    }
  }

  bool configuredOf(SetupStatusViewModel vm) =>
      this == DirectoryConfigTarget.clientDir
      ? vm.isClientDirConfigured
      : vm.isServerDirConfigured;

  String? errorOf(SetupStatusViewModel vm) =>
      this == DirectoryConfigTarget.clientDir
      ? vm.clientDirError.value
      : vm.serverDirError.value;

  String? pathOf(SetupStatusViewModel vm) =>
      this == DirectoryConfigTarget.clientDir
      ? vm.clientDir.value
      : vm.serverDir.value;

  Future<bool> save(
    BuildContext context,
    SetupStatusViewModel vm,
    String path,
  ) async {
    try {
      final saved = await (this == DirectoryConfigTarget.clientDir
          ? vm.saveClientDir(path)
          : vm.saveServerDir(path));
      if (!saved && context.mounted) {
        final error = errorOf(vm);
        if (error != null) DialogUtil.instance.error(error);
      }
      return saved;
    } catch (error) {
      if (context.mounted) {
        DialogUtil.instance.error('保存目录失败：${FoxyExceptions.message(error)}');
      }
      return false;
    }
  }
}
