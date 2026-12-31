import 'dart:io';
import 'dart:typed_data';

import 'package:foxy_game/asset.dart';
import 'package:foxy_game/src/asset/game_mpq_source.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  late Directory tempDir;
  late Directory clientRoot;
  late Directory outputDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('foxy_icons_test_');
    clientRoot = Directory(p.join(tempDir.path, 'client'));
    clientRoot.createSync(recursive: true);
    outputDir = Directory(p.join(tempDir.path, 'out'));
    outputDir.createSync();
  });

  tearDown(() {
    tempDir.deleteSync(recursive: true);
  });

  List<int> content(int marker) => [marker, 1, 2, 3];

  group('findLocaleDataDir', () {
    test('Finds zhCN in the preferred locale order', () {
      _buildFakeClient(
        clientRoot,
        locale: 'enUS',
        archives: {'locale-enUS.MPQ': {}},
      );
      _buildFakeClient(
        clientRoot,
        locale: 'zhCN',
        archives: {'locale-zhCN.MPQ': {}},
      );
      final dir = GameIconExtractor.findLocaleDataDir(clientRoot.path);
      expect(p.basename(dir!), 'zhCN');
    });

    test('Without a preferred match, uses the first locale directory containing MPQs', () {
      _buildFakeClient(
        clientRoot,
        locale: 'frFR',
        archives: {'locale-frFR.MPQ': {}},
      );
      final dir = GameIconExtractor.findLocaleDataDir(clientRoot.path);
      expect(p.basename(dir!), 'frFR');
    });

    test('A non-client directory returns null', () {
      expect(GameIconExtractor.findLocaleDataDir(tempDir.path), isNull);
      expect(
        GameIconExtractor.findLocaleDataDir(p.join(clientRoot.path, '不存在')),
        isNull,
      );
    });
  });

  group('archiveChain', () {
    test('Locale MPQs are ordered by category with custom patches last', () {
      final dataDir = _buildFakeClient(
        clientRoot,
        archives: {
          'patch-zhCN-2.MPQ': {},
          'patch-zhCN.MPQ': {},
          'locale-zhCN.MPQ': {},
          'patch-Z.MPQ': {}, // custom-named patch
          'zzz_custom.MPQ': {},
        },
      );
      final chain = GameIconExtractor.archiveChain(
        p.join(clientRoot.path, 'Data'),
        dataDir.path,
        'zhCN',
      );
      expect(chain.map(p.basename).toList(), [
        'locale-zhCN.MPQ', // 1 locale base
        'patch-zhCN.MPQ', // 3 locale patch
        'patch-zhCN-2.MPQ',
        'patch-Z.MPQ', // 4 custom
        'zzz_custom.MPQ',
      ]);
    });

    test('Official root archives have the lowest priority and are overridden by locale archives', () {
      _buildFakeClient(
        clientRoot,
        locale: 'zhCN',
        archives: {'locale-zhCN.MPQ': {}},
      );
      final dataDir = Directory(p.join(clientRoot.path, 'Data'));
      // Official big packs live in the root
      for (final name in ['common.MPQ', 'patch.MPQ', 'patch-2.MPQ']) {
        File(p.join(dataDir.path, name)).writeAsBytesSync([0]);
      }
      final chain = GameIconExtractor.archiveChain(
        dataDir.path,
        p.join(dataDir.path, 'zhCN'),
        'zhCN',
      );
      expect(chain.map(p.basename).toList(), [
        'common.MPQ',
        'patch.MPQ',
        'patch-2.MPQ',
        'locale-zhCN.MPQ',
      ]);
    });

    test('Custom root MPQs have the highest priority', () {
      _buildFakeClient(
        clientRoot,
        locale: 'zhCN',
        archives: {'locale-zhCN.MPQ': {}},
      );
      final dataDir = Directory(p.join(clientRoot.path, 'Data'));
      File(p.join(dataDir.path, 'custom-icons.MPQ')).writeAsBytesSync([0]);
      final chain = GameIconExtractor.archiveChain(
        dataDir.path,
        p.join(dataDir.path, 'zhCN'),
        'zhCN',
      );
      expect(chain.map(p.basename).toList(), [
        'locale-zhCN.MPQ',
        'custom-icons.MPQ',
      ]);
    });
  });

  group('extract', () {
    test('Higher-priority archives override icons with the same name', () {
      _buildFakeClient(
        clientRoot,
        archives: {
          'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
          'patch-zhCN.MPQ': {
            r'Interface\Icons\Inv_Foo.blp': content(2), // different case
          },
        },
      );
      final result = _extractor(clientRoot, outputDir, {
        'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
        'patch-zhCN.MPQ': {r'Interface\Icons\Inv_Foo.blp': content(2)},
      }).extract();

      expect(result.success, isTrue);
      expect(result.extracted, 1);
      final dest = File(p.join(outputDir.path, 'inv_foo.blp'));
      expect(dest.existsSync(), isTrue);
      expect(dest.readAsBytesSync(), content(2)); // higher priority wins
    });

    test('Includes Spellbook files and flattens icon names with normalized .tga paths', () {
      _buildFakeClient(
        clientRoot,
        archives: {
          'locale-zhCN.MPQ': {
            r'Interface\Icons\INV_Shoulder_94.blp': content(1),
            r'Interface\Spellbook\UI-Glyph-Rune-1.blp': content(2),
          },
        },
      );
      final result = _extractor(clientRoot, outputDir, {
        'locale-zhCN.MPQ': {
          r'Interface\Icons\INV_Shoulder_94.blp': content(1),
          r'Interface\Spellbook\UI-Glyph-Rune-1.blp': content(2),
        },
      }).extract();

      expect(result.success, isTrue);
      expect(result.extracted, 2);
      // .tga leftover paths from the DBC normalize to the same bare name
      expect(
        GameIconPaths.normalizeIconName(r'Interface\Icons\INV_Shoulder_94.tga'),
        'inv_shoulder_94',
      );
      expect(
        File(p.join(outputDir.path, 'inv_shoulder_94.blp')).existsSync(),
        isTrue,
      );
      expect(
        File(p.join(outputDir.path, 'ui-glyph-rune-1.blp')).existsSync(),
        isTrue,
      );
    });

    test('Skips existing output so repeated extraction is idempotent', () {
      _buildFakeClient(
        clientRoot,
        archives: {
          'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
        },
      );
      final extractor = _extractor(clientRoot, outputDir, {
        'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
      });
      File(p.join(outputDir.path, 'inv_foo.blp')).writeAsBytesSync(content(9));

      final result = extractor.extract();
      expect(result.extracted, 0);
      expect(result.skipped, 1);
      expect(result.success, isTrue);
      expect(
        File(p.join(outputDir.path, 'inv_foo.blp')).readAsBytesSync(),
        content(9),
      );
    });

    test(
      'An archive open failure is counted and other archives still extract',
      () {
        _buildFakeClient(
          clientRoot,
          archives: {
            'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
            'patch-zhCN.MPQ': {r'Interface\Icons\INV_Bar.blp': content(2)},
          },
        );
        final result = _extractor(clientRoot, outputDir, {
          'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
          // patch-zhCN.MPQ missing → openSource throws
        }).extract();

        expect(result.extracted, 1);
        expect(result.failed, 1);
        expect(
          FoxyTexts.chinese.resolve(result.issues.single),
          contains('patch-zhCN.MPQ'),
        );
        expect(result.success, isFalse);
      },
    );

    test('Cancellation stops extraction early and marks it canceled', () {
      _buildFakeClient(
        clientRoot,
        archives: {
          'locale-zhCN.MPQ': {
            r'Interface\Icons\INV_Aaa.blp': content(1),
            r'Interface\Icons\INV_Bbb.blp': content(2),
            r'Interface\Icons\INV_Ccc.blp': content(3),
          },
        },
      );
      // Called once for the scan phase + once per file; cancel triggers on
      // the 2nd file.
      var cancelledAfter = 2;
      final result = _extractor(clientRoot, outputDir, {
        'locale-zhCN.MPQ': {
          r'Interface\Icons\INV_Aaa.blp': content(1),
          r'Interface\Icons\INV_Bbb.blp': content(2),
          r'Interface\Icons\INV_Ccc.blp': content(3),
        },
      }).extract(isCancelled: () => cancelledAfter-- <= 0);

      expect(result.cancelled, isTrue);
      expect(result.extracted, 1);
      expect(
        result.skipped + result.extracted + result.failed,
        1,
        reason: 'extraction must stop after cancellation',
      );
    });

    test(
      'Custom root MPQs override matching icons from official locale archives',
      () {
        _buildFakeClient(
          clientRoot,
          archives: {
            'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
          },
        );
        // Root-level custom patch (the most common custom-client shape)
        final dataDir = Directory(p.join(clientRoot.path, 'Data'));
        final customArchives = <String, Map<String, List<int>>>{
          'zzz_custom.MPQ': {
            r'Interface\Icons\INV_Foo.blp': content(9),
            r'Interface\Icons\INV_Custom_Only.blp': content(7),
          },
        };
        File(p.join(dataDir.path, 'zzz_custom.MPQ')).writeAsBytesSync([0]);
        final result = _extractor(clientRoot, outputDir, {
          ...{
            'locale-zhCN.MPQ': {r'Interface\Icons\INV_Foo.blp': content(1)},
          },
          ...customArchives,
        }).extract();

        expect(result.success, isTrue);
        expect(result.extracted, 2);
        // Official icon overridden by a custom pack
        expect(
          File(p.join(outputDir.path, 'inv_foo.blp')).readAsBytesSync(),
          content(9),
        );
        // New icons from a custom pack are collected
        expect(
          File(p.join(outputDir.path, 'inv_custom_only.blp')).existsSync(),
          isTrue,
        );
      },
    );

    test('A non-client directory returns a failure result', () {
      final result = _extractor(tempDir, outputDir, const {}).extract();
      expect(result.success, isFalse);
      expect(result.failed, 1);
      final message = FoxyTexts.chinese.resolve(result.issues.single);
      expect(message, contains('Data'));
      expect(message, contains('没有 Data 目录'));
    });

    test(
      'When Data contains no MPQs, the error lists the subdirectories checked',
      () {
        Directory(p.join(clientRoot.path, 'Data', 'enUS'))
            .createSync(recursive: true);
        Directory(p.join(clientRoot.path, 'Data', 'zhCN'))
            .createSync(recursive: true);
        final result = _extractor(clientRoot, outputDir, const {}).extract();
        expect(result.success, isFalse);
        expect(result.failed, 1);
        final zhMessage = FoxyTexts.chinese.resolve(result.issues.single);
        expect(zhMessage, contains('没有含 MPQ 归档的子目录'));
        expect(zhMessage, contains('enUS, zhCN'));
        final enMessage = FoxyTexts.english.resolve(result.issues.single);
        expect(enMessage, contains('enUS, zhCN'));
        expect(enMessage, isNot(contains('、')));
      },
    );
  });
}

/// Builds a fake client structure in a temp dir:
/// `client/Data/<locale>/<archive>.MPQ`.
Directory _buildFakeClient(
  Directory root, {
  String locale = 'zhCN',
  Map<String, Map<String, List<int>>> archives = const {},
}) {
  final dataDir = Directory(p.join(root.path, 'Data', locale));
  dataDir.createSync(recursive: true);
  archives.forEach((name, files) {
    File(p.join(dataDir.path, name)).writeAsBytesSync([0]);
  });
  return dataDir;
}

/// Builds the extractor: openSource returns an in-memory fake by archive
/// name.
GameIconExtractor _extractor(
  Directory clientRoot,
  Directory outputDir,
  Map<String, Map<String, List<int>>> archives, {
  Map<String, _FakeMpqSource>? created,
}) {
  return GameIconExtractor(
    openSource: (archivePath) {
      final name = p.basename(archivePath);
      final files = archives[name];
      if (files == null) {
        // Simulate a corrupted/unopenable archive in a real environment.
        throw StateError('cannot open archive: $name');
      }
      final source = _FakeMpqSource(files);
      created?[name] = source;
      return source;
    },
    clientDir: clientRoot.path,
    outputDir: outputDir.path,
  );
}

/// In-memory fake MPQ source.
final class _FakeMpqSource implements GameMpqSource {
  /// In-archive path (`\`-separated) → content bytes. The content's first
  /// byte is a marker value for verifying overrides.
  final Map<String, List<int>> _files;

  bool closed = false;
  int extractCalls = 0;
  _FakeMpqSource(this._files);

  @override
  List<String> get files => _files.keys.toList();

  @override
  void close() {
    closed = true;
  }

  @override
  Uint8List extract(String name) {
    extractCalls++;
    final data = _files[name];
    if (data == null) {
      throw StateError('not found: $name');
    }
    return Uint8List.fromList(data);
  }
}
