import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/pickpocketing_loot_template_view.dart';
import 'package:foxy/feature/game_data/creature/page/creature_template/skinning_loot_template_view.dart';
import 'package:foxy/feature/game_data/item/page/item_template/item_loot_template_view.dart';
import 'package:foxy/feature/game_data/item/page/item_template/milling_loot_template_view.dart';
import 'package:foxy/feature/game_data/item/page/item_template/prospecting_loot_template_view.dart';
import 'package:foxy/feature/game_data/loot/entity/game_object_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/item_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/milling_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/pickpocketing_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/prospecting_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/skinning_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/entity/spell_loot_template_entity.dart';
import 'package:foxy/feature/game_data/loot/repository/game_object_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/item_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/milling_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/pickpocketing_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/prospecting_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/skinning_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/repository/spell_loot_template_repository.dart';
import 'package:foxy/feature/game_data/loot/view_model/game_object_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/item_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/milling_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/pickpocketing_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/prospecting_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/skinning_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/loot/view_model/spell_loot_template_linked_list_view_model.dart';
import 'package:foxy/feature/game_data/spell/page/spell/spell_loot_template_view.dart';
import 'package:foxy/feature/game_data/world/page/game_object_template/game_object_loot_template_view.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    GetIt.instance
      ..registerSingleton<PickpocketingLootTemplateRepository>(
        _PickpocketingRepo(),
      )
      ..registerSingleton<SkinningLootTemplateRepository>(_SkinningRepo())
      ..registerSingleton<ItemLootTemplateRepository>(_ItemLootRepo())
      ..registerSingleton<MillingLootTemplateRepository>(_MillingRepo())
      ..registerSingleton<ProspectingLootTemplateRepository>(_ProspectingRepo())
      ..registerSingleton<SpellLootTemplateRepository>(_SpellLootRepo())
      ..registerSingleton<GameObjectLootTemplateRepository>(_GoLootRepo())
      ..registerFactory(PickpocketingLootTemplateLinkedListViewModel.new)
      ..registerFactory(SkinningLootTemplateLinkedListViewModel.new)
      ..registerFactory(ItemLootTemplateLinkedListViewModel.new)
      ..registerFactory(MillingLootTemplateLinkedListViewModel.new)
      ..registerFactory(ProspectingLootTemplateLinkedListViewModel.new)
      ..registerFactory(SpellLootTemplateLinkedListViewModel.new)
      ..registerFactory(GameObjectLootTemplateLinkedListViewModel.new);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets('All loot sub-table views display #reference on reference rows', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final cases = <(Widget, String, String)>[
      (
        const PickpocketingLootTemplateView(linkKey: 1),
        '11 (R)',
        '引用掉落模板 #91001',
      ),
      (const SkinningLootTemplateView(linkKey: 1), '12 (R)', '引用掉落模板 #91002'),
      (const ItemLootTemplateView(linkKey: 1), '13 (R)', '引用掉落模板 #91003'),
      (const MillingLootTemplateView(linkKey: 1), '14 (R)', '引用掉落模板 #91004'),
      (
        const ProspectingLootTemplateView(linkKey: 1),
        '15 (R)',
        '引用掉落模板 #91005',
      ),
      (const SpellLootTemplateView(spellId: 1), '16 (R)', '引用掉落模板 #91006'),
      (const GameObjectLootTemplateView(linkKey: 1), '17 (R)', '引用掉落模板 #91007'),
    ];

    for (final (widget, slotText, refText) in cases) {
      await tester.pumpWidget(ShadApp(home: Scaffold(body: widget)));
      await tester.pumpAndSettle();
      expect(find.text(slotText), findsOneWidget);
      expect(find.text(refText), findsOneWidget);
    }
  });
}

class _GoLootRepo extends GameObjectLootTemplateRepository {
  @override
  Future<int> countGameObjectLootTemplates(int entry) async => 1;

  @override
  Future<List<BriefGameObjectLootTemplateEntity>>
  getBriefGameObjectLootTemplates(int entry, {int page = 1}) async => const [
    BriefGameObjectLootTemplateEntity(entry: 1, item: 17, reference: 91007),
  ];
}

class _ItemLootRepo extends ItemLootTemplateRepository {
  @override
  Future<int> countItemLootTemplates(int entry) async => 1;

  @override
  Future<List<BriefItemLootTemplateEntity>> getBriefItemLootTemplates(
    int entry, {
    int page = 1,
  }) async => const [
    BriefItemLootTemplateEntity(entry: 1, item: 13, reference: 91003),
  ];
}

class _MillingRepo extends MillingLootTemplateRepository {
  @override
  Future<int> countMillingLootTemplates(int entry) async => 1;

  @override
  Future<List<BriefMillingLootTemplateEntity>> getBriefMillingLootTemplates(
    int entry, {
    int page = 1,
  }) async => const [
    BriefMillingLootTemplateEntity(entry: 1, item: 14, reference: 91004),
  ];
}

class _PickpocketingRepo extends PickpocketingLootTemplateRepository {
  @override
  Future<int> countPickpocketingLootTemplates(int entry) async => 1;

  @override
  Future<List<BriefPickpocketingLootTemplateEntity>>
  getBriefPickpocketingLootTemplates(int entry, {int page = 1}) async => const [
    BriefPickpocketingLootTemplateEntity(entry: 1, item: 11, reference: 91001),
  ];
}

class _ProspectingRepo extends ProspectingLootTemplateRepository {
  @override
  Future<int> countProspectingLootTemplates(int entry) async => 1;

  @override
  Future<List<BriefProspectingLootTemplateEntity>>
  getBriefProspectingLootTemplates(int entry, {int page = 1}) async => const [
    BriefProspectingLootTemplateEntity(entry: 1, item: 15, reference: 91005),
  ];
}

class _SkinningRepo extends SkinningLootTemplateRepository {
  @override
  Future<int> countSkinningLootTemplates(int entry) async => 1;

  @override
  Future<List<BriefSkinningLootTemplateEntity>> getBriefSkinningLootTemplates(
    int entry, {
    int page = 1,
  }) async => const [
    BriefSkinningLootTemplateEntity(entry: 1, item: 12, reference: 91002),
  ];
}

class _SpellLootRepo extends SpellLootTemplateRepository {
  @override
  Future<int> countSpellLootTemplates(int entry) async => 1;

  @override
  Future<List<BriefSpellLootTemplateEntity>> getBriefSpellLootTemplates(
    int entry, {
    int page = 1,
  }) async => const [
    BriefSpellLootTemplateEntity(entry: 1, item: 16, reference: 91006),
  ];
}
