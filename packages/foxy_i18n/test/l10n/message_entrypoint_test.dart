import 'dart:io';

import 'package:foxy_i18n/message.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

/// Verifies that `package:foxy_i18n/message.dart` exposes compile-time message
/// identities without pulling in the runtime catalog tables.
void main() {
  test(
    'typed messages need no catalog, including fields and nested reasons',
    () {
      const msg = FoxyMessageAccessors.msg;
      expect(msg.assets.extracting, FoxyAssetMessages.extracting);
      expect(
        msg.common.results(2),
        const FoxyMessage.of(FoxyMessageId.commonResults, [2]),
      );
      final failure = msg.errors.saveFailed(msg.errors.duplicateKey);
      expect(failure.id, FoxyMessageId.errorsSaveFailed);
      expect(failure.args, [msg.errors.duplicateKey]);
      expect(() => failure.args.clear(), throwsUnsupportedError);
      final archiveError = msg.assets.noLocaleArchives(
        folders: 'zhCN',
        clientDir: '/wow',
      );
      expect(archiveError.id, FoxyMessageId.assetsNoLocaleArchives);
      expect(archiveError.args, ['/wow', 'zhCN']);
      expect(
        msg.modules.itemTemplate.fields.firstType('3'),
        isA<FoxyMessage>(),
      );
    },
  );

  test('message entrypoint supports const FoxyMessage', () {
    const extracting = FoxyAssetMessages.extracting;
    const addon = FoxyTabMessages.addon;
    const directExtracting = FoxyMessage.of(FoxyMessageId.assetsExtracting);
    const directAddon = FoxyMessage.of(FoxyMessageId.tabsAddon);

    expect(extracting, directExtracting);
    expect(addon, directAddon);
    expect(extracting.id, FoxyMessageId.assetsExtracting);
    expect(extracting.key, 'assets.extracting');
    expect(addon.key, 'tabs.addon');
  });

  test('lower-layer packages only import message.dart and foxy_generator does not depend on foxy_i18n', () {
    final workspaceRoot = _findWorkspaceRoot();
    final directivePattern = RegExp(
      r'''^\s*(?:import|export)\s+['"]package:foxy_i18n/([^'"]+)['"]''',
      multiLine: true,
    );

    for (final package in ['foxy_annotation', 'foxy_game', 'foxy_core']) {
      final libDir = Directory(
        p.join(workspaceRoot, 'packages', package, 'lib'),
      );
      expect(libDir.existsSync(), isTrue, reason: 'Missing lib/ in $package');
      for (final file in _dartFilesUnder(libDir)) {
        final content = file.readAsStringSync();
        for (final match in directivePattern.allMatches(content)) {
          expect(
            match.group(1),
            'message.dart',
            reason:
                '${p.relative(file.path, from: workspaceRoot)} must only '
                'import package:foxy_i18n/message.dart, found '
                'package:foxy_i18n/${match.group(1)}',
          );
        }
      }
    }

    final generatorDir = p.join(workspaceRoot, 'packages', 'foxy_generator');
    final pubspec = loadYaml(
      File(p.join(generatorDir, 'pubspec.yaml')).readAsStringSync(),
    ) as YamlMap;
    final dependencies = pubspec['dependencies'] as YamlMap?;
    final devDependencies = pubspec['dev_dependencies'] as YamlMap?;
    expect(
      dependencies?.containsKey('foxy_i18n') ?? false,
      isFalse,
      reason:
          'foxy_generator must not declare a direct dependency on foxy_i18n',
    );
    expect(
      devDependencies?.containsKey('foxy_i18n') ?? false,
      isFalse,
      reason: 'foxy_generator must not declare a dev dependency on foxy_i18n',
    );
    for (final file in _dartFilesUnder(
      Directory(p.join(generatorDir, 'lib')),
    )) {
      final content = file.readAsStringSync();
      expect(
        directivePattern.hasMatch(content),
        isFalse,
        reason:
            '${p.relative(file.path, from: workspaceRoot)} must not import foxy_i18n',
      );
    }
  });
}

Iterable<File> _dartFilesUnder(Directory dir) => dir
    .listSync(recursive: true, followLinks: false)
    .whereType<File>()
    .where((file) => file.path.endsWith('.dart'));

String _findWorkspaceRoot() {
  var current = Directory.current.absolute;
  while (true) {
    final packagesDir = Directory(p.join(current.path, 'packages'));
    final rootPubspec = File(p.join(current.path, 'pubspec.yaml'));
    if (packagesDir.existsSync() && rootPubspec.existsSync()) {
      return current.path;
    }
    final parent = current.parent;
    if (parent.path == current.path) {
      throw StateError(
        'Unable to locate workspace root from ${Directory.current.path}',
      );
    }
    current = parent;
  }
}
