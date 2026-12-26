import 'dart:io';

import 'package:foxy_game/asset.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';
import 'package:warcrafty/warcrafty.dart';

void main() {
  late Directory directory;
  late DbcSchema schema;
  late DbcFileWriter util;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('foxy_dbc_export_test_');
    schema = Definitions.spellDuration;
    util = DbcFileWriter();
  });

  tearDown(() async {
    if (await directory.exists()) await directory.delete(recursive: true);
  });

  Map<String, dynamic> sampleRow({
    int id = 1,
    int duration = 1000,
    int durationPerLevel = 25,
    int maxDuration = 2000,
  }) {
    return {
      'ID': id,
      'Duration': duration,
      'DurationPerLevel': durationPerLevel,
      'MaxDuration': maxDuration,
    };
  }

  test('Files produced by DbcFileWriter can be read with warcrafty', () async {
    await util.write(
      schema: schema,
      rows: [sampleRow()],
      outputDirectory: directory.path,
    );

    final path = p.join(directory.path, '${schema.name}.dbc');
    final loader = DbcLoader(path, schema.format);
    expect(loader.recordCount, 1);
    expect(loader.fieldCount, schema.format.length);
    expect(loader.getRecord(0).getInt(0), 1);
    expect(loader.getRecord(0).getInt(1), 1000);
  });

  test('DbcFileWriter preserves input row order without sorting IDs', () async {
    // Order-sensitive DBCs (Talent.dbc) require the file to keep the
    // original row order; the writer must never re-sort by ID.
    await util.write(
      schema: schema,
      rows: [sampleRow(id: 2), sampleRow(id: 1)],
      outputDirectory: directory.path,
    );

    final path = p.join(directory.path, '${schema.name}.dbc');
    final loader = DbcLoader(path, schema.format);
    expect(loader.recordCount, 2);
    expect(loader.getRecord(0).getInt(0), 2);
    expect(loader.getRecord(1).getInt(0), 1);
  });

  test(
    'A missing field fails the write and creates no destination file',
    () async {
      final target = File(p.join(directory.path, '${schema.name}.dbc'));

      await expectLater(
        util.write(
          schema: schema,
          rows: [
            {'ID': 1},
          ],
          outputDirectory: directory.path,
        ),
        throwsFormatException,
      );

      expect(await target.exists(), isFalse);
    },
  );

  test('Validation failure preserves an existing destination file', () async {
    final target = File(p.join(directory.path, '${schema.name}.dbc'));
    await target.writeAsString('original');

    await expectLater(
      util.write(
        schema: schema,
        rows: [
          {'ID': 1},
        ],
        outputDirectory: directory.path,
      ),
      throwsFormatException,
    );

    expect(await target.readAsString(), 'original');
  });

  test('Identical records produce identical files', () async {
    final rows = [sampleRow()];
    final target = File(p.join(directory.path, '${schema.name}.dbc'));

    await util.write(
      schema: schema,
      rows: rows,
      outputDirectory: directory.path,
    );
    final first = await target.readAsBytes();

    await util.write(
      schema: schema,
      rows: rows,
      outputDirectory: directory.path,
    );
    final second = await target.readAsBytes();

    expect(second, first);
  });

  test('DbcFileWriter replaces an existing destination file', () async {
    final target = File(p.join(directory.path, '${schema.name}.dbc'));
    await util.write(
      schema: schema,
      rows: [sampleRow(duration: 1)],
      outputDirectory: directory.path,
    );
    final first = await target.readAsBytes();

    await util.write(
      schema: schema,
      rows: [sampleRow(duration: 999)],
      outputDirectory: directory.path,
    );
    final second = await target.readAsBytes();

    expect(second, isNot(equals(first)));
    final loader = DbcLoader(target.path, schema.format);
    expect(loader.getRecord(0).getInt(1), 999);
  });

  test('DbcFileWriter rejects fractional values for integer fields', () async {
    await expectLater(
      util.write(
        schema: schema,
        rows: [
          {'ID': 1, 'Duration': 1.5, 'DurationPerLevel': 0, 'MaxDuration': 10},
        ],
        outputDirectory: directory.path,
      ),
      throwsFormatException,
    );
  });

  test('DbcFileWriter rejects values outside the int32 range', () async {
    await expectLater(
      util.write(
        schema: schema,
        rows: [sampleRow(id: 2147483648)],
        outputDirectory: directory.path,
      ),
      throwsFormatException,
    );
  });

  test('DbcFileWriter fails when the output directory is missing', () async {
    await expectLater(
      util.write(
        schema: schema,
        rows: [sampleRow()],
        outputDirectory: p.join(directory.path, 'missing_subdir'),
      ),
      throwsA(isA<FileSystemException>()),
    );
  });

  test(
    'DbcFileWriter supports Chinese text, empty strings, and duplicate strings',
    () async {
      final icon = Definitions.spellIcon;
      final rows = [
        {'ID': 1, 'TextureFilename': ''},
        {'ID': 2, 'TextureFilename': '法术/图标_测试'},
        {'ID': 3, 'TextureFilename': '法术/图标_测试'},
      ];

      await util.write(
        schema: icon,
        rows: rows,
        outputDirectory: directory.path,
      );

      final loader = DbcLoader(
        p.join(directory.path, '${icon.name}.dbc'),
        icon.format,
      );
      expect(loader.recordCount, 3);
      expect(loader.getRecord(0).getString(1), '');
      expect(loader.getRecord(1).getString(1), '法术/图标_测试');
      expect(loader.getRecord(2).getString(1), '法术/图标_测试');
    },
  );

  test(
    'normalizeValue handles uint8 boundaries and rejects out-of-range values',
    () {
      expect(util.normalizeValueForTest(0, format: 'b'), 0);
      expect(util.normalizeValueForTest(255, format: 'b'), 255);
      expect(
        () => util.normalizeValueForTest(256, format: 'b'),
        throwsFormatException,
      );
      expect(
        () => util.normalizeValueForTest(-1, format: 'b'),
        throwsFormatException,
      );
    },
  );

  test('normalizeValue accepts booleans and numeric 0 and 1', () {
    expect(util.normalizeValueForTest(true, format: 'l'), isTrue);
    expect(util.normalizeValueForTest(false, format: 'l'), isFalse);
    expect(util.normalizeValueForTest(1, format: 'l'), isTrue);
    expect(util.normalizeValueForTest(0, format: 'l'), isFalse);
    expect(
      () => util.normalizeValueForTest(2, format: 'l'),
      throwsFormatException,
    );
    expect(
      () => util.normalizeValueForTest('yes', format: 'l'),
      throwsFormatException,
    );
  });

  test('normalizeValue rejects NUL in strings', () {
    expect(util.normalizeValueForTest('ok', format: 's'), 'ok');
    expect(
      () => util.normalizeValueForTest('a\x00b', format: 's'),
      throwsFormatException,
    );
  });

  test('Export reports writing, validating, and committing in order', () async {
    final phases = <DbcWritePhase>[];
    await util.write(
      schema: schema,
      rows: [sampleRow()],
      outputDirectory: directory.path,
      onPhase: phases.add,
    );
    expect(phases, [
      DbcWritePhase.writing,
      DbcWritePhase.validating,
      DbcWritePhase.committing,
    ]);
  });

  group('copyDbcFiles', () {
    late Directory sourceDir;
    late Directory targetDir;

    setUp(() async {
      sourceDir = await Directory.systemTemp.createTemp('foxy_copy_src_');
      targetDir = await Directory.systemTemp.createTemp('foxy_copy_dst_');
    });

    tearDown(() async {
      if (await sourceDir.exists()) await sourceDir.delete(recursive: true);
      if (await targetDir.exists()) await targetDir.delete(recursive: true);
    });

    test(
      'Copies .dbc files to the destination and preserves the source files',
      () async {
        final src = File(p.join(sourceDir.path, 'SpellDuration.dbc'))
          ..writeAsBytesSync([1, 2, 3]);
        File(p.join(sourceDir.path, 'notes.txt')).writeAsBytesSync([4]);

        final result = await DbcFileWriter.copyDbcFiles(
          sourceDirectory: sourceDir.path,
          targetDirectory: targetDir.path,
        );

        expect(result.errors, isEmpty);
        expect(result.copied, 1);
        final copied = File(p.join(targetDir.path, 'SpellDuration.dbc'));
        expect(await copied.exists(), isTrue);
        expect(copied.readAsBytesSync(), [1, 2, 3]);
        expect(
          await src.exists(),
          isTrue,
          reason: 'source file must remain intact',
        );
        // Skip files without the .dbc extension.
        expect(File(p.join(targetDir.path, 'notes.txt')).existsSync(), isFalse);
        // No temporary or backup files remain.
        final leftovers = targetDir
            .listSync()
            .where((entity) => entity.path.contains('.foxy.'))
            .toList();
        expect(leftovers, isEmpty);
      },
    );

    test(
      'Copying replaces files with the same names in the destination',
      () async {
        File(p.join(sourceDir.path, 'SpellDuration.dbc'))
            .writeAsBytesSync([1, 2, 3]);
        File(p.join(targetDir.path, 'SpellDuration.dbc'))
            .writeAsBytesSync([9, 9]);

        final result = await DbcFileWriter.copyDbcFiles(
          sourceDirectory: sourceDir.path,
          targetDirectory: targetDir.path,
        );

        expect(result.errors, isEmpty);
        expect(result.copied, 1);
        expect(
          File(p.join(targetDir.path, 'SpellDuration.dbc')).readAsBytesSync(),
          [1, 2, 3],
        );
      },
    );

    test(
      'Cancellation during staging preserves the old file and cleans up',
      () async {
        File(p.join(sourceDir.path, 'A.dbc')).writeAsStringSync('new');
        final old = File(p.join(targetDir.path, 'A.dbc'))
          ..writeAsStringSync('old');
        final result = await DbcFileWriter.copyDbcFiles(
          sourceDirectory: sourceDir.path,
          targetDirectory: targetDir.path,
          isCancelled: () =>
              targetDir.listSync().any((f) => f.path.endsWith('.tmp')),
        );
        expect(result.copied, 0);
        expect(await old.readAsString(), 'old');
        expect(targetDir.listSync(), hasLength(1));
      },
    );
    test('Cancellation after the first commit stops the next copy', () async {
      for (final name in ['A.dbc', 'B.dbc']) {
        File(p.join(sourceDir.path, name)).writeAsStringSync('new');
      }
      final result = await DbcFileWriter.copyDbcFiles(
        sourceDirectory: sourceDir.path,
        targetDirectory: targetDir.path,
        isCancelled: () => File(p.join(targetDir.path, 'A.dbc')).existsSync(),
      );
      expect(result.copied, 1);
      expect(targetDir.listSync(), hasLength(1));
      expect(File(p.join(targetDir.path, 'B.dbc')).existsSync(), isFalse);
    });
    test('Copying is skipped when isCancelled returns true', () async {
      File(p.join(sourceDir.path, 'A.dbc')).writeAsBytesSync([1]);
      File(p.join(sourceDir.path, 'B.dbc')).writeAsBytesSync([2]);

      final result = await DbcFileWriter.copyDbcFiles(
        sourceDirectory: sourceDir.path,
        targetDirectory: targetDir.path,
        isCancelled: () => true,
      );

      expect(result.errors, isEmpty);
      expect(result.copied, 0);
      expect(File(p.join(targetDir.path, 'A.dbc')).existsSync(), isFalse);
      expect(File(p.join(targetDir.path, 'B.dbc')).existsSync(), isFalse);
    });
  });
}
