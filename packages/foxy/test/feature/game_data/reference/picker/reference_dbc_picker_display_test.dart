import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/item/entity/item_random_suffix_entity.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/repository/item_random_suffix_repository.dart';
import 'package:foxy/feature/game_data/reference/entity/char_title_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/mail_template_entity.dart';
import 'package:foxy/feature/game_data/reference/entity/map_info_entity.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/reference/repository/char_title_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/mail_template_repository.dart';
import 'package:foxy/feature/game_data/reference/repository/map_info_repository.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_focus_object_entity.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_focus_object_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeCharTitleRepository charTitles;
  late _FakeMailTemplateRepository mailTemplates;
  late _FakeMapInfoRepository mapInfos;
  late _FakeItemRandomSuffixRepository randomSuffixes;
  late _FakeSpellFocusObjectRepository spellFocusObjects;

  setUp(() {
    charTitles = _FakeCharTitleRepository();
    mailTemplates = _FakeMailTemplateRepository();
    mapInfos = _FakeMapInfoRepository();
    randomSuffixes = _FakeItemRandomSuffixRepository();
    spellFocusObjects = _FakeSpellFocusObjectRepository();
    GetIt.instance
      ..registerSingleton<CharTitleRepository>(charTitles)
      ..registerSingleton<MailTemplateRepository>(mailTemplates)
      ..registerSingleton<MapInfoRepository>(mapInfos)
      ..registerSingleton<ItemRandomSuffixRepository>(randomSuffixes)
      ..registerSingleton<SpellFocusObjectRepository>(spellFocusObjects);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'CharTitle picker displays Chinese, English fallback, and blank empty rows without polluting locale slots',
    (tester) async {
      final controller = IntFieldController()..init(0);
      addTearDown(controller.dispose);

      await _pumpPicker(
        tester,
        FoxyEntityPicker(
          delegate: ReferenceEntityPickerDelegates.charTitle,
          controller: controller,
          placeholder: 'Title',
        ),
      );

      await _openPicker(tester);
      expect(find.text('勇士'), findsOneWidget);
      expect(find.text('Hero_1'), findsOneWidget);
      expect(find.text('-'), findsNothing);

      await tester.tap(find.text('Hero_1'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(controller.collect(), 2);

      // Cancel preserves the selected ID.
      await _openPicker(tester);
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('勇士'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(controller.collect(), 2);

      // Full entity read keeps the original empty zhCN slot intact.
      final full = (await charTitles.getCharTitle(2))!;
      expect(full.nameLangZhCN, '');
      expect(full.nameLangEnUS, 'Hero_1');
    },
  );

  testWidgets(
    'MailTemplate picker displays independent subject and body fallbacks and leaves both-empty blank',
    (tester) async {
      final controller = IntFieldController()..init(0);
      addTearDown(controller.dispose);

      await _pumpPicker(
        tester,
        FoxyEntityPicker(
          delegate: ReferenceEntityPickerDelegates.mailTemplate,
          controller: controller,
          placeholder: 'MailTemplateID',
        ),
      );

      await _openPicker(tester);
      expect(find.text('奖励'), findsOneWidget);
      expect(find.text('Claim it'), findsOneWidget);
      expect(find.text('Letter'), findsOneWidget);
      expect(find.text('你好'), findsOneWidget);
      expect(find.text('-'), findsNothing);

      await tester.tap(find.text('Letter'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(controller.collect(), 2);

      final full = (await mailTemplates.getMailTemplate(2))!;
      expect(full.subjectLangZhCN, '');
      expect(full.subjectLangEnUS, 'Letter');
    },
  );

  testWidgets(
    'Map and PlayerCreateMap pickers render Chinese, English fallback, and blank rows',
    (tester) async {
      final mapController = IntFieldController()..init(0);
      final createMapController = IntFieldController()..init(0);
      addTearDown(mapController.dispose);
      addTearDown(createMapController.dispose);

      await _pumpPicker(
        tester,
        Column(
          children: [
            FoxyEntityPicker(
              delegate: ReferenceEntityPickerDelegates.map,
              controller: mapController,
              placeholder: 'Map',
            ),
            FoxyEntityPicker(
              delegate: ReferenceEntityPickerDelegates.playerCreateMap,
              controller: createMapController,
              placeholder: 'CreateMap',
            ),
          ],
        ),
      );

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01).first);
      await tester.pumpAndSettle();
      expect(find.text('东部王国'), findsOneWidget);
      expect(find.text('Kalimdor'), findsOneWidget);
      expect(find.text('卡利姆多副本'), findsOneWidget);
      expect(find.text('-'), findsNothing);
      await tester.tap(find.text('Kalimdor'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(mapController.collect(), 1);

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01).last);
      await tester.pumpAndSettle();
      expect(find.text('东部王国'), findsOneWidget);
      expect(find.text('Kalimdor'), findsOneWidget);
      expect(find.text('卡利姆多副本'), findsNothing);
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();
      expect(createMapController.collect(), 0);
    },
  );

  testWidgets(
    'ItemRandomSuffix and SpellFocusObject pickers fall back for English-only rows and leave both-empty blank',
    (tester) async {
      final suffixController = IntFieldController()..init(0);
      final focusController = IntFieldController()..init(0);
      addTearDown(suffixController.dispose);
      addTearDown(focusController.dispose);

      await _pumpPicker(
        tester,
        Column(
          children: [
            FoxyEntityPicker(
              delegate: ItemEntityPickerDelegates.itemRandomSuffix,
              controller: suffixController,
              placeholder: 'RandomSuffix',
            ),
            FoxyEntityPicker(
              delegate: SpellEntityPickerDelegates.spellFocusObject,
              controller: focusController,
              placeholder: 'RequiresSpellFocus',
            ),
          ],
        ),
      );

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01).first);
      await tester.pumpAndSettle();
      expect(find.text('猛虎之'), findsOneWidget);
      expect(find.text('of the Bear'), findsNWidgets(2));
      expect(find.text('-'), findsNothing);
      await tester.tap(find.text('of the Bear').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(suffixController.collect(), 2);

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01).last);
      await tester.pumpAndSettle();
      expect(find.text('铁砧'), findsOneWidget);
      expect(find.text('Anvil'), findsOneWidget);
      expect(find.text('-'), findsNothing);
      await tester.tap(find.text('Anvil'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();
      expect(focusController.collect(), 2);
    },
  );
}

Future<void> _openPicker(WidgetTester tester) async {
  await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
  await tester.pumpAndSettle();
}

Future<void> _pumpPicker(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

class _FakeCharTitleRepository extends CharTitleRepository {
  static const _fullRows = <int, CharTitleEntity>{
    1: CharTitleEntity(id: 1, nameLangZhCN: '勇士', nameLangEnUS: 'Champion'),
    2: CharTitleEntity(id: 2, nameLangZhCN: '', nameLangEnUS: 'Hero_1'),
    3: CharTitleEntity(id: 3, nameLangZhCN: '', nameLangEnUS: ''),
  };

  @override
  Future<int> countCharTitles({CharTitleFilter? filter}) async =>
      _filtered(filter).length;

  @override
  Future<List<BriefCharTitleEntity>> getBriefCharTitles({
    int page = 1,
    CharTitleFilter? filter,
  }) async => _filtered(filter)
      .map(
        (e) => BriefCharTitleEntity(
          id: e.id,
          nameLangZhCN: e.nameLangZhCN.trim().isNotEmpty
              ? e.nameLangZhCN
              : e.nameLangEnUS,
        ),
      )
      .toList();

  @override
  Future<CharTitleEntity?> getCharTitle(int key) async => _fullRows[key];

  List<CharTitleEntity> _filtered(CharTitleFilter? filter) => _fullRows.values
      .where((e) => filter == null || filter.id == 0 || e.id == filter.id)
      .toList();
}

class _FakeItemRandomSuffixRepository extends ItemRandomSuffixRepository {
  static const _rows = <BriefItemRandomSuffixEntity>[
    BriefItemRandomSuffixEntity(
      id: 1,
      nameLangZhCN: '猛虎之',
      internalName: 'of the Tiger',
    ),
    BriefItemRandomSuffixEntity(
      id: 2,
      nameLangZhCN: '',
      internalName: 'of the Bear',
    ),
    BriefItemRandomSuffixEntity(id: 3, nameLangZhCN: '', internalName: ''),
  ];

  @override
  Future<int> countItemRandomSuffixes({ItemRandomSuffixFilter? filter}) async =>
      _rows.length;

  @override
  Future<List<BriefItemRandomSuffixEntity>> getBriefItemRandomSuffixes({
    int page = 1,
    ItemRandomSuffixFilter? filter,
  }) async => _rows;
}

class _FakeMailTemplateRepository extends MailTemplateRepository {
  static const _fullRows = <int, MailTemplateEntity>{
    1: MailTemplateEntity(
      id: 1,
      subjectLangZhCN: '奖励',
      subjectLangEnUS: '',
      bodyLangZhCN: '',
      bodyLangEnUS: 'Claim it',
    ),
    2: MailTemplateEntity(
      id: 2,
      subjectLangZhCN: '',
      subjectLangEnUS: 'Letter',
      bodyLangZhCN: '你好',
      bodyLangEnUS: '',
    ),
    3: MailTemplateEntity(
      id: 3,
      subjectLangZhCN: '',
      subjectLangEnUS: '',
      bodyLangZhCN: '',
      bodyLangEnUS: '',
    ),
  };

  @override
  Future<int> countMailTemplates({MailTemplateFilter? filter}) async =>
      _fullRows.length;

  @override
  Future<List<BriefMailTemplateEntity>> getBriefMailTemplates({
    int page = 1,
    MailTemplateFilter? filter,
  }) async => _fullRows.values
      .map(
        (e) => BriefMailTemplateEntity(
          id: e.id,
          subjectLangZhCN: e.subjectLangZhCN.trim().isNotEmpty
              ? e.subjectLangZhCN
              : e.subjectLangEnUS,
          bodyLangZhCN: e.bodyLangZhCN.trim().isNotEmpty
              ? e.bodyLangZhCN
              : e.bodyLangEnUS,
        ),
      )
      .toList();

  @override
  Future<MailTemplateEntity?> getMailTemplate(int key) async => _fullRows[key];
}

class _FakeMapInfoRepository extends MapInfoRepository {
  static const _rows = <BriefMapInfoEntity>[
    BriefMapInfoEntity(id: 0, mapNameLangZhCN: '东部王国', instanceType: 0),
    BriefMapInfoEntity(id: 1, mapNameLangZhCN: 'Kalimdor', instanceType: 0),
    BriefMapInfoEntity(id: 2, mapNameLangZhCN: '卡利姆多副本', instanceType: 1),
    BriefMapInfoEntity(id: 3, mapNameLangZhCN: '', instanceType: 0),
  ];

  @override
  Future<int> countMapInfos({
    MapInfoFilter? filter,
    bool nonInstanceableOnly = false,
  }) async => _filtered(nonInstanceableOnly).length;

  @override
  Future<List<BriefMapInfoEntity>> getBriefMapInfos({
    int page = 1,
    MapInfoFilter? filter,
    bool nonInstanceableOnly = false,
  }) async => _filtered(nonInstanceableOnly);

  List<BriefMapInfoEntity> _filtered(bool nonInstanceableOnly) =>
      _rows.where((e) => !nonInstanceableOnly || e.instanceType == 0).toList();
}

class _FakeSpellFocusObjectRepository extends SpellFocusObjectRepository {
  static const _rows = <BriefSpellFocusObjectEntity>[
    BriefSpellFocusObjectEntity(id: 1, nameLangZhCN: '铁砧', nameLangEnUS: ''),
    BriefSpellFocusObjectEntity(id: 2, nameLangZhCN: '', nameLangEnUS: 'Anvil'),
    BriefSpellFocusObjectEntity(id: 3, nameLangZhCN: '', nameLangEnUS: ''),
  ];

  @override
  Future<int> countSpellFocusObjects({SpellFocusObjectFilter? filter}) async =>
      _rows.length;

  @override
  Future<List<BriefSpellFocusObjectEntity>> getBriefSpellFocusObjects({
    int page = 1,
    SpellFocusObjectFilter? filter,
  }) async => _rows;
}
