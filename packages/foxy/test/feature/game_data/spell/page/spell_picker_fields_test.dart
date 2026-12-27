import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/item/entity/item_template_entity.dart';
import 'package:foxy/feature/game_data/item/picker/item_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/item/repository/item_template_repository.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_entity.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_focus_object_entity.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_reagent_section_view.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_view.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_focus_object_repository.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_detail_view_model.dart';
import 'package:foxy/feature/game_data/world/entity/dbc_faction_entity.dart';
import 'package:foxy/feature/game_data/world/picker/world_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_repository.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeSpellRepository spellRepo;
  late _FakeSpellFocusObjectRepository focusRepo;
  late _FakeItemTemplateRepository itemRepo;
  late _FakeDbcFactionRepository factionRepo;

  setUp(() {
    spellRepo = _FakeSpellRepository();
    focusRepo = _FakeSpellFocusObjectRepository();
    itemRepo = _FakeItemTemplateRepository();
    factionRepo = _FakeDbcFactionRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton<SpellRepository>(spellRepo)
      ..registerSingleton<SpellFocusObjectRepository>(focusRepo)
      ..registerSingleton<ItemTemplateRepository>(itemRepo)
      ..registerSingleton<DbcFactionRepository>(factionRepo);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'SpellView wires RequiresSpellFocus to spellFocusObject picker and preserves ID on cancel',
    (tester) async {
      final vm = SpellDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 133);

      await _pump(tester, SpellView(viewModel: vm));

      final pickerFinder = _picker('RequiresSpellFocus');
      expect(pickerFinder, findsOneWidget);
      expect(
        tester.widget<FoxyEntityPicker>(pickerFinder).delegate,
        same(SpellEntityPickerDelegates.spellFocusObject),
      );

      final searchBtn = find.descendant(
        of: pickerFinder,
        matching: find.byIcon(HugeIcons.strokeRoundedSearch01),
      );
      await tester.ensureVisible(searchBtn);
      await tester.tap(searchBtn);
      await tester.pumpAndSettle();
      await tester.tap(find.text('铁砧'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('确定'));
      await tester.pumpAndSettle();

      // Cancel preserves selected ID.
      await tester.tap(searchBtn);
      await tester.pumpAndSettle();
      await tester.tap(find.text('重置'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('熔炉'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('取消'));
      await tester.pumpAndSettle();

      await vm.persist();
      expect(spellRepo.saved?.requiresSpellFocus, 11);
    },
  );

  testWidgets(
    'SpellReagentSectionView wires Reagent0..7, MinFactionID, and ModalNextSpell pickers with select/cancel/save consistency',
    (tester) async {
      final vm = SpellDetailViewModel();
      addTearDown(vm.dispose);
      await vm.initSignals(key: 133);

      await _pump(
        tester,
        SingleChildScrollView(child: SpellReagentSectionView(viewModel: vm)),
      );

      for (var i = 0; i < 8; i++) {
        final reagentFinder = _picker('Reagent$i');
        expect(reagentFinder, findsOneWidget);
        expect(
          tester.widget<FoxyEntityPicker>(reagentFinder).delegate,
          same(ItemEntityPickerDelegates.itemTemplate),
        );
      }
      expect(
        tester.widget<FoxyEntityPicker>(_picker('MinFactionID')).delegate,
        same(WorldEntityPickerDelegates.dbcFaction),
      );
      expect(
        tester.widget<FoxyEntityPicker>(_picker('ModalNextSpell')).delegate,
        same(SpellEntityPickerDelegates.spell),
      );

      // Select Reagent0 = 501, then cancel on 502.
      await _selectThenCancel(
        tester,
        placeholder: 'Reagent0',
        confirmText: '符文布',
        cancelText: '奥术粉尘',
      );
      // Select MinFactionID = 72, then cancel on 76.
      await _selectThenCancel(
        tester,
        placeholder: 'MinFactionID',
        confirmText: '暴风城',
        cancelText: '奥格瑞玛',
      );
      // Select ModalNextSpell = 9001, then cancel on 9002.
      await _selectThenCancel(
        tester,
        placeholder: 'ModalNextSpell',
        confirmText: '火球术',
        cancelText: '寒冰箭',
      );

      await vm.persist();
      expect(spellRepo.saved?.reagent0, 501);
      expect(spellRepo.saved?.minFactionID, 72);
      expect(spellRepo.saved?.modalNextSpell, 9001);
    },
  );
}

Finder _picker(String placeholder) => find.byWidgetPredicate(
  (w) => w is FoxyEntityPicker && w.placeholder == placeholder,
);

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(ShadApp(home: Scaffold(body: child)));
  await tester.pumpAndSettle();
}

Future<void> _selectThenCancel(
  WidgetTester tester, {
  required String placeholder,
  required String confirmText,
  required String cancelText,
}) async {
  final searchBtn = find.descendant(
    of: _picker(placeholder),
    matching: find.byIcon(HugeIcons.strokeRoundedSearch01),
  );
  await tester.ensureVisible(searchBtn);
  await tester.tap(searchBtn);
  await tester.pumpAndSettle();
  await tester.tap(find.text(confirmText));
  await tester.pumpAndSettle();
  await tester.tap(find.text('确定'));
  await tester.pumpAndSettle();

  await tester.ensureVisible(searchBtn);
  await tester.tap(searchBtn);
  await tester.pumpAndSettle();
  await tester.tap(find.text('重置'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(cancelText));
  await tester.pumpAndSettle();
  await tester.tap(find.text('取消'));
  await tester.pumpAndSettle();
}

class _FakeDbcFactionRepository extends DbcFactionRepository {
  static const _rows = <BriefDbcFactionEntity>[
    BriefDbcFactionEntity(id: 72, nameLangZhCN: '暴风城'),
    BriefDbcFactionEntity(id: 76, nameLangZhCN: '奥格瑞玛'),
  ];

  @override
  Future<int> countDbcFactions({DbcFactionFilter? filter}) async =>
      _filtered(filter).length;

  @override
  Future<List<BriefDbcFactionEntity>> getBriefDbcFactions({
    int page = 1,
    DbcFactionFilter? filter,
  }) async => _filtered(filter);

  List<BriefDbcFactionEntity> _filtered(DbcFactionFilter? filter) => _rows
      .where((e) => filter == null || filter.id == 0 || e.id == filter.id)
      .toList();
}

class _FakeItemTemplateRepository extends ItemTemplateRepository {
  static const _rows = <BriefItemTemplateEntity>[
    BriefItemTemplateEntity(entry: 501, name: 'Runecloth', localeName: '符文布'),
    BriefItemTemplateEntity(
      entry: 502,
      name: 'Arcane Powder',
      localeName: '奥术粉尘',
    ),
  ];

  @override
  Future<int> countItemTemplates({ItemTemplateFilter? filter}) async =>
      _filtered(filter).length;

  @override
  Future<List<BriefItemTemplateEntity>> getBriefItemTemplates({
    int page = 1,
    ItemTemplateFilter? filter,
  }) async => _filtered(filter);

  List<BriefItemTemplateEntity> _filtered(ItemTemplateFilter? filter) => _rows
      .where(
        (e) => filter == null || filter.entry == 0 || e.entry == filter.entry,
      )
      .toList();
}

class _FakeSpellFocusObjectRepository extends SpellFocusObjectRepository {
  static const _rows = <BriefSpellFocusObjectEntity>[
    BriefSpellFocusObjectEntity(id: 11, nameLangZhCN: '铁砧'),
    BriefSpellFocusObjectEntity(id: 12, nameLangZhCN: '熔炉'),
  ];

  @override
  Future<int> countSpellFocusObjects({SpellFocusObjectFilter? filter}) async =>
      _filtered(filter).length;

  @override
  Future<List<BriefSpellFocusObjectEntity>> getBriefSpellFocusObjects({
    int page = 1,
    SpellFocusObjectFilter? filter,
  }) async => _filtered(filter);

  List<BriefSpellFocusObjectEntity> _filtered(SpellFocusObjectFilter? filter) =>
      _rows
          .where((e) => filter == null || filter.id == 0 || e.id == filter.id)
          .toList();
}

class _FakeSpellRepository extends SpellRepository {
  static const _rows = <BriefSpellEntity>[
    BriefSpellEntity(id: 9001, name: 'Fireball', localeName: '火球术'),
    BriefSpellEntity(id: 9002, name: 'Frostbolt', localeName: '寒冰箭'),
  ];

  SpellEntity? saved;

  @override
  Future<int> countSpells({SpellFilter? filter}) async =>
      _filtered(filter).length;

  @override
  Future<List<BriefSpellEntity>> getBriefSpells({
    int page = 1,
    SpellFilter? filter,
  }) async => _filtered(filter);

  @override
  Future<SpellEntity?> getSpell(int key) async => SpellEntity(id: key);

  @override
  Future<void> updateSpell(int originalKey, SpellEntity spell) async {
    saved = spell;
  }

  List<BriefSpellEntity> _filtered(SpellFilter? filter) => _rows
      .where((e) => filter == null || filter.id == 0 || e.id == filter.id)
      .toList();
}
