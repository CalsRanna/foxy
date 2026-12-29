import 'dart:async';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:foxy/shared/l10n/language_pack.dart';
import 'package:foxy/shared/state/language_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:signals/signals_flutter.dart';

class LanguageDialog extends StatefulWidget {
  /// Maximum diagnostic entries rendered per section before truncation.
  static const previewLimit = 100;

  final LanguageViewModel model;
  final ConfigUtil config;
  final Future<LanguagePack?> Function()? loadPack;

  const LanguageDialog({
    super.key,
    required this.model,
    required this.config,
    this.loadPack,
  });

  @override
  State<LanguageDialog> createState() => _LanguageDialogState();
}

class _LanguageDialogState extends State<LanguageDialog> {
  static const _types = [
    XTypeGroup(label: 'Foxy', extensions: ['foxylang']),
  ];
  LanguagePack? _preview;
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final labels = t.language;
    final preview = _preview;
    return SignalBuilder(
      builder: (_) {
        final model = widget.model;
        final selected = model.selected.value;
        final installed = model.installed.value;
        final loadingInstalled = model.loading.value;
        final enabled = !_busy && !model.saving.value;
        Widget option(String? id, String name, {Widget? trailing}) {
          final button = FoxyButton.outline(
            enabled: enabled,
            onPressed: () => _run(() async {
              await model.select(widget.config, id);
              if (context.mounted) Navigator.of(context).pop();
            }),
            leading: selected == id
                ? const Icon(HugeIcons.strokeRoundedTick01)
                : null,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth:
                    DialogUtil.constraints(
                      context,
                      size: DialogSize.medium,
                    ).maxWidth *
                    .6,
              ),
              child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          );
          if (trailing == null) return button;
          return Row(
            children: [
              Expanded(child: button),
              const SizedBox(width: FoxyTheme.spacingSm),
              trailing,
            ],
          );
        }

        return FoxyDialog(
          title: labels.title,
          size: DialogSize.medium,
          description: labels.description,
          actions: [
            FoxyButton.outline(
              enabled: enabled,
              onPressed: () {
                if (preview == null) {
                  Navigator.of(context).pop();
                } else {
                  setState(() => _preview = null);
                }
              },
              child: Text(t.common.cancel),
            ),
            if (preview != null)
              FoxyButton(
                enabled: enabled,
                onPressed: () => _run(() async {
                  await model.select(
                    widget.config,
                    preview.id,
                    install: preview,
                  );
                  if (context.mounted) Navigator.of(context).pop();
                }),
                child: Text(labels.install),
              ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingSm,
            children: [
              if (preview == null) ...[
                option(null, labels.system),
                option(LanguageViewModel.zh, labels.officialZh),
                option(LanguageViewModel.en, labels.officialEn),
                for (final pack in installed.values)
                  option(
                    pack.id,
                    '${pack.name} · ${pack.texts.locale} · ${pack.id}',
                    trailing: FoxyIconButton.destructive(
                      icon: HugeIcons.strokeRoundedDelete02,
                      enabled: enabled,
                      size: FoxyIconButtonSize.xs,
                      semanticLabel: labels.delete,
                      onPressed: () => _run(() => _remove(pack.id)),
                    ),
                  ),
                if (loadingInstalled)
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: FoxyTheme.spacingSm,
                    ),
                    child: Center(
                      child: FoxyLoadingIndicator(size: FoxyTheme.iconSizeMd),
                    ),
                  ),
                const Divider(),
                Wrap(
                  spacing: FoxyTheme.spacingSm,
                  runSpacing: FoxyTheme.spacingSm,
                  children: [
                    FoxyButton(
                      enabled: enabled,
                      onPressed: () => _run(_open),
                      child: Text(labels.check),
                    ),
                    FoxyButton.outline(
                      enabled: enabled,
                      onPressed: () => _run(() => _export()),
                      child: Text(labels.exportTemplate),
                    ),
                    if (installed[selected] case final pack?)
                      FoxyButton.outline(
                        enabled: enabled,
                        onPressed: () => _run(() => _export(pack)),
                        child: Text(labels.exportPack),
                      ),
                  ],
                ),
              ] else ...[
                FoxyDialog.sectionTitle(
                  context,
                  '${preview.name} · ${preview.texts.locale}',
                ),
                FoxyDialog.hint(context, preview.id),
                FoxyDialog.body(
                  labels.report(
                    current: preview.report.translated,
                    total: preview.report.total,
                    invalid: preview.report.invalid.length,
                  ),
                ),
                if (installed.containsKey(preview.id))
                  FoxyDialog.body(labels.replace),
                if (preview.report.issues.isNotEmpty) ...[
                  FoxyDialog.sectionTitle(context, labels.issues),
                  SelectionArea(
                    child: FoxyDialog.body(
                      [
                        for (final issue in preview.report.issues.take(
                          LanguageDialog.previewLimit,
                        ))
                          '${issue.path} · ${issue.kind.name}: ${issue.detail}',
                        if (preview.report.issues.length >
                            LanguageDialog.previewLimit)
                          labels.moreNotShown(
                            preview.report.issues.length -
                                LanguageDialog.previewLimit,
                          ),
                      ].join('\n'),
                    ),
                  ),
                ],
                if (preview.report.missing.isNotEmpty) ...[
                  FoxyDialog.sectionTitle(context, labels.missing),
                  SelectionArea(
                    child: FoxyDialog.body(
                      [
                        for (final path in preview.report.missing.take(
                          LanguageDialog.previewLimit,
                        ))
                          path,
                        if (preview.report.missing.length >
                            LanguageDialog.previewLimit)
                          labels.moreNotShown(
                            preview.report.missing.length -
                                LanguageDialog.previewLimit,
                          ),
                      ].join('\n'),
                    ),
                  ),
                ],
                if (preview.report.unreachablePluralForms.isNotEmpty) ...[
                  FoxyDialog.sectionTitle(context, labels.pluralFormsTitle),
                  SelectionArea(
                    child: FoxyDialog.body(
                      labels.pluralForms(
                        preview.report.unreachablePluralForms.join(', '),
                      ),
                    ),
                  ),
                ],
              ],
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    unawaited(widget.model.loadInstalled(widget.config));
  }

  Future<void> _export([LanguagePack? pack]) async {
    final chinese = context.t.locale.startsWith('zh');
    final target = await getSaveLocation(
      suggestedName: '${pack?.id ?? 'template'}.foxylang',
      acceptedTypeGroups: _types,
    );
    if (target == null || !mounted) return;
    final path = target.path.toLowerCase().endsWith('.foxylang')
        ? target.path
        : '${target.path}.foxylang';
    await File(path).writeAsBytes(
      pack?.export() ?? LanguagePack.template(chinese: chinese),
      flush: true,
    );
    if (mounted) {
      DialogUtil.instance.successMessage(FoxyTexts.msg.language.exported);
    }
  }

  Future<void> _open() async {
    final loader = widget.loadPack;
    final pack = await (loader != null ? loader() : _pickPack());
    if (pack != null && mounted) setState(() => _preview = pack);
  }

  Future<LanguagePack?> _pickPack() async {
    final file = await openFile(acceptedTypeGroups: _types);
    if (file == null || !mounted) return null;
    return LanguagePack.readAsync(File(file.path));
  }

  Future<void> _remove(String id) async {
    final confirmed = await DialogUtil.instance.confirm(
      title: context.t.language.delete,
      description: context.t.language.deleteDescription,
      confirmText: context.t.common.delete,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    await widget.model.remove(widget.config, id);
    if (mounted) {
      DialogUtil.instance.successMessage(FoxyTexts.msg.language.deleted);
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } on FormatException {
      if (mounted) {
        DialogUtil.instance.errorMessage(FoxyTexts.msg.language.invalid);
      }
    } catch (error) {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.language.failed(FoxyExceptions.describe(error)),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
