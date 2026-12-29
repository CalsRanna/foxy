import 'dart:convert';
import 'dart:io';

import 'package:foxy_i18n/language_source.dart';

const _targets = [
  ('FoxyDefaults', 'lib/foxy_defaults.g.dart', {'metadata', 'filters', 'tabs'}),
  (
    'GameDefaults',
    '../foxy_game/lib/game_defaults.g.dart',
    {'definitions', 'game'},
  ),
  (
    'FoxyUiDefaults',
    '../foxy_ui/lib/src/foxy_ui_defaults.g.dart',
    {'uiDefaults'},
  ),
];

/// Single source of truth for localized labels shared with `foxy_ui`.
/// Drives both `FoxyUiDefaults` (standalone Chinese fallbacks) and
/// `FoxyUiLabels` (the InheritedWidget provided by `FoxyTextScope`).
const _uiLabelFields = [
  (name: 'back', key: 'common.pagination.back', plural: false),
  (name: 'copy', key: 'common.copy', plural: false),
  (name: 'create', key: 'common.create', plural: false),
  (name: 'delete', key: 'common.delete', plural: false),
  (name: 'edit', key: 'common.edit', plural: false),
  (name: 'forward', key: 'common.pagination.forward', plural: false),
  (name: 'jump', key: 'common.pagination.jump', plural: false),
  (name: 'newRecord', key: 'common.newRecord', plural: false),
  (name: 'next', key: 'common.pagination.next', plural: false),
  (name: 'noData', key: 'common.noData', plural: false),
  (name: 'page', key: 'common.pagination.page', plural: false),
  (name: 'previous', key: 'common.pagination.previous', plural: false),
  (name: 'reset', key: 'common.reset', plural: false),
  (name: 'results', key: 'common.results', plural: true),
  (name: 'search', key: 'common.search', plural: false),
];

/// Annotations, domain options and UI defaults must stay const. They cannot
/// depend on the host application, its locale, or the Flutter runtime.
void generateDefaults(Map<String, String> files, bool check) {
  final data = LanguageSource.read(files);
  final uiKeys = {for (final field in _uiLabelFields) field.key};
  for (final (name, path, groups) in _targets) {
    final owner = path.split('/').last.replaceFirst('.g.dart', '.dart');
    final out = StringBuffer()
      ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
      ..writeln('// dart format off')
      ..writeln("part of '$owner';")
      ..writeln()
      ..writeln('abstract final class $name {');
    for (final key in data.keys.toList()..sort()) {
      final parts = key.split('.');
      if (!groups.contains(parts.first) &&
          !(name == 'FoxyUiDefaults' && uiKeys.contains(key))) {
        continue;
      }
      final field =
          parts.first +
          parts.skip(1).map((s) => s[0].toUpperCase() + s.substring(1)).join();
      final value = jsonEncode(data[key]).replaceAll(r'$', r'\$');
      out.writeln('  static const $field = $value;');
    }
    out.writeln('}');
    writeGenerated(path, out.toString(), check);
  }
  _generateUiLabels(check);
}

bool isDefault(String path) =>
    _targets.any((t) => t.$3.contains(path.split('.').first));

void writeGenerated(String path, String code, bool check) {
  final normalized = code.replaceAll('\r\n', '\n');
  final file = File(path);
  if (check) {
    if (!file.existsSync() ||
        file.readAsStringSync().replaceAll('\r\n', '\n') != normalized) {
      throw StateError(
        'Run dart run tool/generate_i18n.dart in packages/foxy_i18n',
      );
    }
  } else {
    file.writeAsStringSync(normalized);
  }
}

void _generateUiLabels(bool check) {
  final out = StringBuffer()
    ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
    ..writeln('// dart format off')
    ..writeln("part of 'foxy_ui_labels.dart';")
    ..writeln()
    ..writeln(
      '/// Supplied by the host so shared widgets do not depend on an app catalog.',
    )
    ..writeln('class FoxyUiLabels extends InheritedWidget {');
  for (final field in _uiLabelFields) {
    final type = field.plural ? 'String Function(int)' : 'String';
    out.writeln('  final $type ${field.name};');
  }
  out
    ..writeln()
    ..writeln('  const FoxyUiLabels({')
    ..writeln('    super.key,')
    ..writeln('    required super.child,');
  for (final field in _uiLabelFields) {
    out.writeln('    required this.${field.name},');
  }
  out
    ..writeln('  });')
    ..writeln()
    ..writeln('  @override')
    ..writeln('  bool updateShouldNotify(FoxyUiLabels oldWidget) =>');
  for (var i = 0; i < _uiLabelFields.length; i++) {
    final name = _uiLabelFields[i].name;
    final suffix = i == _uiLabelFields.length - 1 ? ';' : ' ||';
    out.writeln('      $name != oldWidget.$name$suffix');
  }
  out
    ..writeln()
    ..writeln('  static FoxyUiLabels? maybeOf(BuildContext context) =>')
    ..writeln(
      '      context.dependOnInheritedWidgetOfExactType<FoxyUiLabels>();',
    )
    ..writeln('}');
  writeGenerated(
    '../foxy_ui/lib/src/foxy_ui_labels.g.dart',
    out.toString(),
    check,
  );
}
