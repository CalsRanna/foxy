import 'dart:io';

import 'package:flutter/material.dart';
import 'package:foxy/app/catalog/foxy_shortcut.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
import 'package:foxy/shared/ui/form/foxy_int_filter_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

typedef _FilterResult = ({List<String> values, int? submitted});

/// Lays out the pinned header and body of a standalone list page.
/// Only applied filters live in the view model, including during pagination.
class FoxyListPageLayout extends StatelessWidget {
  final String title;
  final Widget? headerBottom;
  final List<FoxyStringInput> filters;
  final VoidCallback onSearch;
  final Widget child;

  const FoxyListPageLayout({
    super.key,
    required this.title,
    this.headerBottom,
    required this.filters,
    required this.onSearch,
    required this.child,
  }) : assert(filters.length >= 1 && filters.length <= 6);

  @override
  Widget build(BuildContext context) {
    final terms = context.t.shared.listFilter;
    void open() => _open(context);
    final content = ListenableBuilder(
      listenable: Listenable.merge([
        for (final field in filters) field.controller.controller,
      ]),
      builder: (context, child) {
        final conditions = <Widget>[];
        for (final field in filters) {
          final value = field.controller.controller.text.trim();
          if (value.isEmpty) continue;
          final text = terms.condition(
            label: field.caption.label,
            value: value,
          );
          conditions.add(_condition(context, field, text));
        }
        return FoxyListToolbarScope(
          filterButton: SizedBox(
            height: FoxyTheme.buttonSizeLg,
            child: FoxyButton.outline(
              onPressed: open,
              child: Text(terms.button),
            ),
          ),
          conditions: conditions,
          child: child!,
        );
      },
      child: child,
    );
    return CallbackShortcuts(
      bindings: {
        FoxyShortcut.filterList.activator(isMac: Platform.isMacOS): open,
      },
      child: Focus(
        autofocus: true,
        skipTraversal: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FoxyPageHeader(
              title: title,
              bottom: headerBottom,
              showBottomBorder: true,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(FoxyTheme.spacingLg),
                child: content,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _condition(BuildContext context, FoxyStringInput field, String text) {
    void remove() {
      field.controller.controller.clear();
      onSearch();
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 240),
      child: FoxyButton.ghost(
        backgroundColor: FoxyTheme.colorsOf(context).secondary,
        onPressed: remove,
        trailing: const Icon(
          HugeIcons.strokeRoundedCancel01,
          size: FoxyTheme.iconSizeSm,
        ),
        child: Flexible(
          child: Text(
            text,
            semanticsLabel: context.t.shared.listFilter.remove(text),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: FoxyTheme.fontSizeSmall),
          ),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context) async {
    final result = await DialogUtil.show<_FilterResult>(
      context: context,
      builder: (context) => _ListFilterDialog(
        title: context.t.shared.listFilter.title(title),
        filters: filters,
      ),
    );
    if (!context.mounted || result == null) return;
    for (final (index, field) in filters.indexed) {
      field.controller.controller.text = result.values[index];
    }
    final submitted = result.submitted;
    if (submitted != null && filters[submitted].onSubmitted != null) {
      filters[submitted].onSubmitted!(result.values[submitted]);
    } else {
      onSearch();
    }
  }
}

class _ListFilterDialog extends StatefulWidget {
  final String title;
  final List<FoxyStringInput> filters;

  const _ListFilterDialog({required this.title, required this.filters});

  @override
  State<_ListFilterDialog> createState() => _ListFilterDialogState();
}

class _ListFilterDialogState extends State<_ListFilterDialog> {
  late final _drafts = [for (final field in widget.filters) _draft(field)];
  late final _focus = [for (final _ in widget.filters) FocusNode()];

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return FoxyDialog(
      size: DialogSize.medium,
      title: widget.title,
      actions: [
        FoxyButton.outline(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(t.common.cancel),
        ),
        FoxyButton(onPressed: _submit, child: Text(t.common.search)),
      ],
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: FoxyTheme.spacingLg,
        children: [for (var i = 0; i < _drafts.length; i++) _field(i)],
      ),
    );
  }

  @override
  void dispose() {
    for (final draft in _drafts) {
      draft.dispose();
    }
    for (final node in _focus) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _focus.first.requestFocus();
  }

  TextBackedFieldController<Object?> _draft(FoxyStringInput field) {
    final controller = field.controller;
    final TextBackedFieldController<Object?> draft =
        controller is IntFilterFieldController
        ? IntFilterFieldController(fallback: controller.fallback)
        : StringFieldController();
    draft.controller.text = controller.controller.text;
    return draft;
  }

  FoxyFormItem _field(int index) {
    final caption = widget.filters[index].caption;
    final draft = _drafts[index];
    void submit(String _) => _submit(index);
    return FoxyFormItem(
      label: caption.label,
      child: draft is IntFilterFieldController
          ? FoxyIntFilterInput(
              controller: draft,
              focusNode: _focus[index],
              placeholder: caption.column,
              onSubmitted: submit,
            )
          : FoxyStringInput(
              controller: draft,
              focusNode: _focus[index],
              placeholder: caption.column,
              onSubmitted: submit,
            ),
    );
  }

  void _submit([int? submitted]) {
    final values = <String>[];
    for (final (index, draft) in _drafts.indexed) {
      var text = draft.controller.text.trim();
      if (draft is IntFilterFieldController && text.isNotEmpty) {
        final number = int.tryParse(text);
        if (number == null) {
          _focus[index].requestFocus();
          DialogUtil.show<void>(
            context: context,
            barrierDismissible: false,
            builder: (context) =>
                DialogUtil.errorDialog(context, context.t.errors.format),
          );
          return;
        }
        final field = widget.filters[index];
        if (number == draft.fallback &&
            field is FoxyIntFilterInput &&
            !field.includeFallback) {
          text = '';
        }
      }
      values.add(text);
    }
    Navigator.of(context).pop((values: values, submitted: submitted));
  }
}

extension _FilterCaption on FoxyStringInput {
  // Official filter strings use "Label (column)" with full- or half-width
  // parentheses. Keep translations without a column suffix intact.
  static final _columnSuffix = RegExp(
    r'\s*[(\uFF08]([^()\uFF08\uFF09]+)[)\uFF09]$',
  );

  ({String label, String column}) get caption {
    final text = placeholder ?? '';
    final suffix = _columnSuffix.firstMatch(text);
    if (suffix == null) return (label: text, column: text);
    return (label: text.substring(0, suffix.start), column: suffix[1]!);
  }
}
