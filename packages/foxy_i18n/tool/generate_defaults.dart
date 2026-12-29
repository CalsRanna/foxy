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

/// Annotations, domain options and UI defaults must stay const. They cannot
/// depend on the host application, its locale, or the Flutter runtime.
void generateDefaults(Map<String, String> files, bool check) {
  final data = LanguageSource.read(files);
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
          !(name == 'FoxyUiDefaults' &&
              (key.startsWith('common.pagination.') ||
                  const {
                    'common.results',
                    'common.newRecord',
                    'common.search',
                    'common.reset',
                    'common.create',
                    'common.edit',
                    'common.copy',
                    'common.delete',
                    'common.noData',
                  }.contains(key)))) {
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
