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
Future<void> generateDefaults(Map<String, String> files, bool check) async {
  final data = LanguageSource.read(files);
  for (final (name, path, groups) in _targets) {
    final owner = path.split('/').last.replaceFirst('.g.dart', '.dart');
    final out = StringBuffer(
      "// GENERATED CODE - DO NOT MODIFY BY HAND\npart of '$owner';\nabstract final class $name {\n",
    );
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
      out.writeln(' static const $field = $value;');
    }
    out.writeln('}');
    await writeGenerated(path, out.toString(), check);
  }
}

bool isDefault(String path) =>
    _targets.any((t) => t.$3.contains(path.split('.').first));

Future<void> writeGenerated(String path, String code, bool check) async {
  final process = await Process.start(Platform.resolvedExecutable, [
    'format',
    '--summary=none',
    '-o',
    'show',
    '--language-version=3.13',
  ]);
  final output = process.stdout.transform(utf8.decoder).join();
  final errors = process.stderr.transform(utf8.decoder).join();
  process.stdin.write(code);
  await process.stdin.close();
  if (await process.exitCode != 0) throw FormatException(await errors);
  final file = File(path);
  final formatted = await output;
  if (check) {
    if (!file.existsSync() ||
        file.readAsStringSync().replaceAll('\r\n', '\n') !=
            formatted.replaceAll('\r\n', '\n')) {
      throw StateError(
        'Run dart run tool/generate_i18n.dart in packages/foxy_i18n',
      );
    }
  } else {
    file.writeAsStringSync(formatted);
  }
}
