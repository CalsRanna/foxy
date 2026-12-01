import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  const allowedLayers = {
    'constant': {'constant', 'model'},
    'entity': {'constant', 'entity', 'model'},
    'event': {'entity', 'event', 'infrastructure', 'model'},
    'exception': {'exception'},
    'model': {'constant', 'model'},
    'theme': {'model', 'theme'},
    'infrastructure': {'constant', 'exception', 'infrastructure', 'model'},
    'repository': {
      'constant',
      'entity',
      'exception',
      'infrastructure',
      'model',
      'repository',
    },
    'use_case': {
      'constant',
      'entity',
      'event',
      'exception',
      'infrastructure',
      'model',
      'repository',
      'use_case',
    },
    'view_model': {
      'constant',
      'entity',
      'event',
      'exception',
      'infrastructure',
      'model',
      'repository',
      'use_case',
      'view_model',
    },
    'router': {'entity', 'model', 'page', 'router'},
    'widget': {
      'constant',
      'entity',
      'exception',
      'infrastructure',
      'model',
      'router',
      'theme',
      'view_model',
      'widget',
    },
    'page': {
      'constant',
      'entity',
      'exception',
      'infrastructure',
      'model',
      'page',
      'router',
      'theme',
      'use_case',
      'view_model',
      'widget',
    },
  };
  const encapsulatedPackages = {
    'foxy_agent',
    'foxy_annotation',
    'foxy_game_definition',
    'foxy_game_file',
    'foxy_widget',
  };
  final directive = RegExp(
    r'''^\s*(?:import|export)\s+['"]((?:package|dart):[^'"]+)['"]''',
    multiLine: true,
  );
  final transaction = RegExp(r'\bDatabaseTransaction\b|\.transaction\s*\(');

  for (final entry in allowedLayers.entries) {
    test('${entry.key} keeps its dependencies within its layer boundary', () {
      final sources = Directory(p.join('lib', entry.key))
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => p.extension(file.path) == '.dart')
          .toList();
      expect(sources, isNotEmpty);

      final violations = <String>[];
      for (final file in sources) {
        final allowed = {
          ...entry.value,
          if (p.isWithin(
            p.join('lib', 'widget', 'picker', 'delegate'),
            file.path,
          ))
            'repository',
        };
        final source = file.readAsStringSync();
        if (entry.key == 'repository' && transaction.hasMatch(source)) {
          violations.add('${file.path} coordinates a database transaction');
        }
        for (final match in directive.allMatches(source)) {
          final rawUri = match.group(1)!;
          final uri = Uri.parse(rawUri);
          if (uri.scheme == 'dart') {
            if (entry.key == 'model' && uri.path == 'ui') {
              violations.add('${file.path} couples a shared model to $rawUri');
            }
            continue;
          }
          final segments = uri.pathSegments;
          final localePickerSave =
              p.basename(file.path) == 'foxy_locale_picker_delegates.dart' &&
              uri.path ==
                  'foxy/use_case/locale/apply_database_locale_changes_use_case.dart';
          if ((segments.first == 'foxy' &&
                  !allowed.contains(segments[1]) &&
                  !localePickerSave) ||
              (segments.first == 'foxy_widget' &&
                  !allowed.contains('widget'))) {
            violations.add('${file.path} imports $uri');
          }
          if (encapsulatedPackages.contains(segments.first) &&
              segments.length > 1 &&
              segments[1] == 'src') {
            violations.add('${file.path} imports a private package API: $uri');
          }
          if (entry.key == 'model' &&
              {
                'flutter',
                'lucide_icons_flutter',
                'shadcn_ui',
                'signals_flutter',
              }.contains(segments.first)) {
            violations.add('${file.path} couples a shared model to $uri');
          }
          if (entry.key == 'use_case' &&
              {'signals', 'signals_flutter'}.contains(segments.first)) {
            violations.add(
              '${file.path} holds reactive Signal state inside use_case: $uri',
            );
          }
        }
      }

      expect(violations, isEmpty, reason: violations.join('\n'));
    });
  }

  test(
    'root entrypoints do not import private src/ APIs of workspace packages',
    () {
      final rootFiles = Directory('lib')
          .listSync(recursive: false)
          .whereType<File>()
          .where((file) => p.extension(file.path) == '.dart')
          .toList();
      expect(rootFiles, isNotEmpty);

      final violations = <String>[];
      for (final file in rootFiles) {
        final source = file.readAsStringSync();
        for (final match in directive.allMatches(source)) {
          final uri = Uri.parse(match.group(1)!);
          if (uri.scheme != 'package') continue;
          final segments = uri.pathSegments;
          if (encapsulatedPackages.contains(segments.first) &&
              segments.length > 1 &&
              segments[1] == 'src') {
            violations.add('${file.path} imports a private package API: $uri');
          }
        }
      }

      expect(violations, isEmpty, reason: violations.join('\n'));
    },
  );
}
