import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/shared/l10n/language_pack.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/state/language_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:path/path.dart' as p;

void main() {
  test('both template exports can be installed without a translation tool', () {
    for (final chinese in [true, false]) {
      final bytes = LanguagePack.template(chinese: chinese);
      final pack = LanguagePack.decode(bytes);
      expect(pack.texts.invalid, isEmpty);
      expect(pack.texts.missing, isEmpty);
      expect(pack.texts.common.results(1), chinese ? '共 1 条' : '1 result');
      expect(
        pack.texts.modules.itemTemplate.fields.name,
        chinese ? '名称' : 'Name',
      );
      expect(pack.export(), bytes);
    }
  });

  test('invalid zip, identity, paths, duplicate ids and unusable files are rejected', () {
    for (final bytes in [
      Uint8List.fromList([1, 2, 3]),
      Uint8List(LanguagePack.maxBytes + 1),
      _archive('bad', 'save: OK', path: '../common.yaml'),
      _archive('../bad', 'save: OK'),
      _archive('official:en-US', 'save: OK'),
      _archive('bad', 'fields:\n  name: Foo', more: 'name: Bar'),
      _archive('bad', 'save: "{evil}"'),
      _archive('bad', 'save: Bad\nsave: Bad'),
    ]) {
      expect(() => LanguagePack.decode(bytes), throwsFormatException);
    }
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
      expect(first.texts.invalid, ['common.results']);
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
}

Uint8List _archive(
  String id,
  String text, {
  String path = 'common.yaml',
  String? more,
}) {
  final archive = Archive()
    ..add(
      ArchiveFile.string(
        'manifest.yaml',
        'format: 1\nid: "$id"\nlocale: en-US\nname: "$id"',
      ),
    )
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
