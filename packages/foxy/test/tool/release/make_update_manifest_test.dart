import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:foxy/shared/platform/update_service.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

import '../../../tool/release/make_update_manifest.dart';

void main() {
  test(
    'Nightly uses the workflow build, exact asset name and Git notes',
    () async {
      final dir = Directory.systemTemp.createTempSync('foxy_nightly_');
      addTearDown(() => dir.deleteSync(recursive: true));
      const name = 'foxy-nightly-20261222-96d4449.zip';
      final zip = File(p.join(dir.path, name))..writeAsBytesSync([1, 2, 3]);
      final notes = File(p.join(dir.path, 'release_notes.md'))
        ..writeAsStringSync('## Nightly\n\n- feat(foxy): 新功能\n');
      final out = File(p.join(dir.path, 'nightly.yaml'));
      await MakeUpdateManifest.run([
        '--tag',
        'nightly',
        '--zip',
        zip.path,
        '--build-number',
        '42',
        '--label',
        '20261224 · f8ec600',
        '--notes-file',
        notes.path,
        '--out',
        out.path,
      ]);

      final manifest = loadYaml(out.readAsStringSync()) as YamlMap;
      expect(manifest['appId'], UpdateService.expectedAppId);
      final entry = (manifest['releases'] as YamlList).single as YamlMap;
      final update = UpdateManifestInfo.fromMap(entry);
      expect(update.channel, 'nightly');
      expect(update.isPrerelease, isTrue);
      expect(update.buildNumber, '42');
      expect(update.label, '20261224 · f8ec600');
      expect(update.displayVersion, 'Nightly 20261224 · f8ec600');
      expect(
        update.zipUrl.toString(),
        'https://github.com/CalsRanna/foxy/releases/download/nightly/$name',
      );
      expect(update.notes, notes.readAsStringSync().trim());
      expect(update.sizeBytes, zip.lengthSync());
      expect(update.sha256, sha256.convert(zip.readAsBytesSync()).toString());
    },
  );
}
