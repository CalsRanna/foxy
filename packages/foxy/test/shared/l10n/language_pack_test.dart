import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/l10n/language_pack.dart';
import 'package:foxy/shared/l10n/language_pack_store.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/state/language_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:path/path.dart' as p;

void main() {
  test('both template exports can be installed without a translation tool', () {
    for (final chinese in [true, false]) {
      final bytes = LanguagePack.template(chinese: chinese);
      final pack = LanguagePack.decode(bytes);
      expect(pack.report.total, FoxyTextId.values.length);
      expect(pack.report.translated, pack.report.total);
      expect(pack.report.issues, isEmpty);
      expect(pack.report.unreachablePluralForms, isEmpty);
      expect(pack.report.invalid, isEmpty);
      expect(pack.report.missing, isEmpty);
      expect(pack.texts.common.results(1), chinese ? '共 1 条' : '1 result');
      expect(
        pack.texts.modules.itemTemplate.fields.name,
        chinese ? '名称' : 'Name',
      );
      expect(pack.export(), bytes);
    }
  });

  test('macOS archive metadata entries are ignored', () {
    final archive = Archive();
    void add(String path, String content) =>
        archive.add(ArchiveFile.string(path, content));
    add('manifest.yaml', 'format: 1\nid: "mac"\nlocale: en-US\nname: "Mac"\n');
    archive.add(ArchiveFile.directory('__MACOSX/'));
    add('__MACOSX/._common.yaml', 'resource fork');
    add('.DS_Store', 'finder metadata');
    add('common/.DS_Store', 'finder metadata');
    add('._common.yaml', 'resource fork');
    add('Thumbs.db', 'windows metadata');
    add('common.yaml', 'save: OK');

    final pack = LanguagePack.decode(ZipEncoder().encodeBytes(archive));

    expect(pack.id, 'mac');
    expect(pack.texts.common.save, 'OK');
    expect(pack.report.invalid, isEmpty);
  });

  test('invalid zip, identity, paths, duplicate ids and unusable files are rejected', () {
    final symlinkArchive = Archive()
      ..add(
        ArchiveFile.string(
          'manifest.yaml',
          'format: 1\nid: "bad"\nlocale: en-US\nname: "bad"\n',
        ),
      )
      ..add(ArchiveFile.string('common.yaml', 'save: OK'))
      ..add(ArchiveFile.string('link.yaml', 'common.yaml')..mode = 0xa1ff);
    for (final bytes in [
      Uint8List.fromList([1, 2, 3]),
      Uint8List(LanguagePack.maxBytes + 1),
      ZipEncoder().encodeBytes(symlinkArchive),
      _archive('bad', 'save: OK', path: '../common.yaml'),
      _archive('../bad', 'save: OK'),
      _archive('official:en-US', 'save: OK'),
      _archive('bad', 'save: OK', fallback: 'fr-FR'),
      _archive('bad', 'fields:\n  name: Foo', more: 'name: Bar'),
      _archive('bad', 'save: "{evil}"'),
      _archive('bad', 'save: Bad\nsave: Bad'),
    ]) {
      expect(() => LanguagePack.decode(bytes), throwsFormatException);
    }
    final defaultFallback = LanguagePack.decode(_archive('de-zh', 'save: OK'));
    expect(defaultFallback.texts.fallbackLocale, 'zh-CN');
    expect(defaultFallback.texts.common.cancel, '取消');
    expect(defaultFallback.report.missing, contains('common.cancel'));
    expect(defaultFallback.report.missing, isNot(contains('common.save')));
    final englishFallback = LanguagePack.decode(
      _archive('de-en', 'save: OK', fallback: 'en-US'),
    );
    expect(englishFallback.texts.fallbackLocale, 'en-US');
    expect(englishFallback.texts.common.cancel, 'Cancel');
    expect(englishFallback.report.missing, contains('common.cancel'));
  });

  test('invalid entries expose structured diagnostics', () {
    final pack = LanguagePack.decode(
      _archive('issues', 'save: OK\nresults: "{bad}"\ncopy: "@common.cancel"'),
    );

    expect(
      pack.report.invalid,
      unorderedEquals(['common.results', 'common.copy']),
    );
    final issues = {for (final issue in pack.report.issues) issue.path: issue};
    expect(issues['common.results']!.kind, PackIssueKind.invalidPlaceholder);
    expect(issues['common.results']!.detail, contains('{bad}'));
    expect(issues['common.copy']!.kind, PackIssueKind.disallowedReference);
    expect(pack.texts.common.results(2), '共 2 条');
  });

  group('LanguagePackStore', () {
    late Directory dir;
    late String configPath;
    late LanguagePackStore store;

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('foxy_pack_store_');
      configPath = _Config(dir).configPath;
      store = LanguagePackStore();
    });
    tearDown(() => dir.delete(recursive: true));

    test(
      'installs, replaces and removes the same edition without stale snapshots',
      () async {
        final first = LanguagePack.decode(_archive('one', 'save: First'));
        final second = LanguagePack.decode(_archive('one', 'save: Second'));
        await store.install(configPath, first);
        final original = await store.scan(configPath);
        expect(original['one'], same(first));
        expect(() => original.clear(), throwsUnsupportedError);
        await store.install(configPath, second);
        expect((await store.scan(configPath))['one'], same(second));
        expect(original['one'], same(first));
        final restored = await LanguagePackStore().read(configPath, 'one');
        expect(restored!.export(), second.export());
        expect(
          await File(p.join(dir.path, 'languages', 'pack-one.foxylang.tmp'))
              .exists(),
          isFalse,
        );
        await store.remove(configPath, 'one');
        expect(await store.read(configPath, 'one'), isNull);
        expect(await store.scan(configPath), isEmpty);
      },
    );

    test(
      'rescans changed files and ignores invalid or mismatched archives',
      () async {
        final pack = LanguagePack.decode(_archive('one', 'save: First'));
        await store.install(configPath, pack);
        final file = File(p.join(dir.path, 'languages', 'pack-one.foxylang'));
        final cached = store.scan(configPath);
        expect(cached, isA<Map<String, LanguagePack>>());
        expect((await cached)['one'], same(pack));
        await file.writeAsBytes(_archive('one', 'save: ChangedExternally'));
        final changed = await store.scan(configPath);
        expect(changed['one']!.texts.common.save, 'ChangedExternally');
        expect(await store.read(configPath, 'one'), same(changed['one']));
        await file.writeAsBytes(_archive('two', 'save: Wrong'));
        expect(await store.scan(configPath), isEmpty);
        expect(await store.read(configPath, 'one'), isNull);
        await file.writeAsString('invalid');
        expect(await store.scan(configPath), isEmpty);
        expect(await store.read(configPath, '../outside'), isNull);
        await expectLater(
          store.remove(configPath, '../outside'),
          throwsArgumentError,
        );
      },
    );

    test(
      'a scan only returns files from its own configuration directory',
      () async {
        final pack = LanguagePack.decode(_archive('one', 'save: First'));
        await store.install(configPath, pack);
        final other = p.join(dir.path, 'second', 'config.yaml');
        expect(await store.scan(other), isEmpty);
        expect(
          (await store.scan(configPath))['one']!.texts.common.save,
          'First',
        );
        await File(p.join(dir.path, 'languages', 'pack-one.foxylang')).delete();
        expect(await store.scan(configPath), isEmpty);
      },
    );
  });

  test(
    'partial editions coexist, persist and can return to system selection',
    () async {
      final dir = await Directory.systemTemp.createTemp('foxy_languages_');
      addTearDown(() => dir.delete(recursive: true));
      final config = _Config(dir);
      final model = FoxyStateViewModel();
      await model.loadPreferences(config);
      expect(model.language.current('en').common.save, 'Save');
      expect(model.language.current('zh').common.save, '保存');
      final first = LanguagePack.decode(
        _archive('one', 'save: First\nresults: "{bad}"'),
      );
      final second = LanguagePack.decode(_archive('two', 'save: Second'));
      expect(first.report.invalid, ['common.results']);
      expect(first.texts.common.results(3), '共 3 条');
      for (final pack in [first, second]) {
        await model.language.select(config, pack.id, install: pack);
        expect(model.language.current('zh'), pack.texts);
      }
      final restored = FoxyStateViewModel();
      await restored.language.loadInstalled(_Config(dir));
      await restored.loadPreferences(_Config(dir));
      expect(
        restored.language.installed.value.keys,
        unorderedEquals(['one', 'two']),
      );
      expect(restored.language.current('zh').common.save, 'Second');
      await restored.language.select(config, 'one');
      expect(restored.language.current('en').common.save, 'First');
      await restored.language.select(config, LanguageViewModel.en);
      expect(restored.language.current('zh').common.save, 'Save');
      await restored.language.select(config, null);
      expect(restored.language.current('zh').common.save, '保存');
      await File(p.join(dir.path, 'languages', 'pack-one.foxylang'))
          .writeAsString('broken');
      await restored.language.loadInstalled(_Config(dir));
      await restored.loadPreferences(_Config(dir));
      expect(restored.language.installed.value.keys, ['two']);
      expect(restored.language.selected.value, isNull);
    },
  );

  test('an installed edition can be removed again', () async {
    final dir = await Directory.systemTemp.createTemp('foxy_languages_');
    addTearDown(() => dir.delete(recursive: true));
    final config = _Config(dir);
    final model = FoxyStateViewModel();
    await model.loadPreferences(config);
    final pack = LanguagePack.decode(_archive('one', 'save: One'));
    await model.language.select(config, pack.id, install: pack);
    expect(model.language.current('en').common.save, 'One');
    expect(
      File(p.join(dir.path, 'languages', 'pack-one.foxylang')).existsSync(),
      isTrue,
    );

    await model.language.remove(config, pack.id);

    expect(model.language.installed.value, isEmpty);
    expect(model.language.selected.value, isNull);
    expect(model.language.current('en').common.save, 'Save');
    expect(
      File(p.join(dir.path, 'languages', 'pack-one.foxylang')).existsSync(),
      isFalse,
    );
    await expectLater(
      model.language.remove(config, pack.id),
      throwsArgumentError,
    );
  });

  test(
    'startup restores only the active community pack and defers full scan',
    () async {
      final dir = await Directory.systemTemp.createTemp('foxy_languages_');
      addTearDown(() => dir.delete(recursive: true));
      final config = _Config(dir);
      final setup = FoxyStateViewModel();
      final first = LanguagePack.decode(_archive('one', 'save: First'));
      final second = LanguagePack.decode(_archive('two', 'save: Second'));
      await setup.language.select(config, first.id, install: first);
      await setup.language.select(config, second.id, install: second);

      // Active community pack 'two' is loaded on startup without loading 'one'.
      final restoredActive = FoxyStateViewModel();
      await restoredActive.loadPreferences(config);
      expect(restoredActive.language.selected.value, 'two');
      expect(restoredActive.language.installed.value.keys, ['two']);
      expect(restoredActive.language.current('zh').common.save, 'Second');

      // Opening the manager scans the directory and reuses the already-loaded pack.
      final activeInstance = restoredActive.language.installed.value['two'];
      await restoredActive.language.loadInstalled(config);
      expect(
        restoredActive.language.installed.value.keys,
        unorderedEquals(['one', 'two']),
      );
      expect(
        identical(
          restoredActive.language.installed.value['two'],
          activeInstance,
        ),
        isTrue,
      );

      // Switching back to an official edition skips scanning the languages directory.
      await setup.language.select(config, LanguageViewModel.en);
      final restoredOfficial = FoxyStateViewModel();
      await restoredOfficial.loadPreferences(config);
      expect(restoredOfficial.language.selected.value, LanguageViewModel.en);
      expect(restoredOfficial.language.installed.value, isEmpty);

      // Invalid or missing saved IDs safely fall back to system selection.
      await config.update({'interface_language': '../escape'});
      final restoredInvalid = FoxyStateViewModel();
      await restoredInvalid.loadPreferences(config);
      expect(restoredInvalid.language.selected.value, isNull);
      expect(restoredInvalid.language.installed.value, isEmpty);

      await config.update({'interface_language': 'missing'});
      final restoredMissing = FoxyStateViewModel();
      await restoredMissing.loadPreferences(config);
      expect(restoredMissing.language.selected.value, isNull);
      expect(restoredMissing.language.installed.value, isEmpty);

      // Background isolate decoding matches synchronous decode output.
      final packFile = File(p.join(dir.path, 'languages', 'pack-one.foxylang'));
      final asyncPack = await LanguagePack.readAsync(packFile);
      expect(asyncPack.id, 'one');
      expect(asyncPack.texts.common.save, 'First');
    },
  );
}

Uint8List _archive(
  String id,
  String text, {
  String path = 'common.yaml',
  String? more,
  String? fallback,
}) {
  final manifest = StringBuffer()
    ..writeln('format: 1')
    ..writeln('id: "$id"')
    ..writeln('locale: en-US')
    ..writeln('name: "$id"');
  if (fallback != null) manifest.writeln('fallback: "$fallback"');
  final archive = Archive()
    ..add(ArchiveFile.string('manifest.yaml', manifest.toString()))
    ..add(ArchiveFile.string(path, text));
  if (more != null) archive.add(ArchiveFile.string('common/fields.yaml', more));
  return ZipEncoder().encodeBytes(archive);
}

class _Config extends ConfigUtil {
  final Directory root;
  _Config(this.root);
  @override
  String get configPath => p.join(root.path, 'config.yaml');
}
