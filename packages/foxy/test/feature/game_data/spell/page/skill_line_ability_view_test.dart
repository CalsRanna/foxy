import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/skill_line_ability_entity.dart';
import 'package:foxy/feature/game_data/spell/page/skill_line/skill_line_ability_view.dart';
import 'package:foxy/feature/game_data/spell/repository/skill_line_ability_repository.dart';
import 'package:foxy/feature/game_data/spell/view_model/skill_line_ability_linked_list_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeSkillLineAbilityRepository repository;

  setUp(() {
    repository = _FakeSkillLineAbilityRepository();
    final bus = EventBus();
    addTearDown(bus.destroy);
    GetIt.instance
      ..registerSingleton(bus)
      ..registerSingleton<SkillLineAbilityRepository>(repository)
      ..registerFactory(SkillLineAbilityLinkedListViewModel.new);
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'SkillLineAbilityView exposes primary key ID input in create and edit dialogs',
    (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ShadApp(
          home: Scaffold(body: SkillLineAbilityView(skillLineId: 171)),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('新增'));
      await tester.pumpAndSettle();

      final idInput = find.byWidgetPredicate(
        (w) => w is FoxyNumberInput<int> && w.placeholder == 'ID',
      );
      expect(idInput, findsOneWidget);

      await tester.enterText(
        find.descendant(of: idInput, matching: find.byType(EditableText)),
        '8801',
      );
      await tester.tap(find.text('保存'));
      await tester.pumpAndSettle();

      expect(repository.stored?.id, 8801);
      expect(repository.stored?.skillLine, 171);

      // Edit existing row and verify primary key ID can be updated.
      await tester.tap(find.text('8801'));
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tap(find.text('8801'));
      await tester.pumpAndSettle();

      expect(idInput, findsOneWidget);
      await tester.enterText(
        find.descendant(of: idInput, matching: find.byType(EditableText)),
        '8802',
      );
      await tester.tap(find.text('更新'));
      await tester.pumpAndSettle();

      expect(repository.updatedOriginalKey?.id, 8801);
      expect(repository.updated?.id, 8802);
    },
  );
}

class _FakeSkillLineAbilityRepository extends SkillLineAbilityRepository {
  SkillLineAbilityEntity? stored;
  SkillLineAbilityKey? updatedOriginalKey;
  SkillLineAbilityEntity? updated;

  @override
  Future<int> countSkillLineAbilities(int skillLineId) async =>
      stored == null ? 0 : 1;

  @override
  Future<SkillLineAbilityEntity> createSkillLineAbility(
    int skillLineId,
  ) async => SkillLineAbilityEntity(id: 5000, skillLine: skillLineId);

  @override
  Future<List<BriefSkillLineAbilityEntity>> getBriefSkillLineAbilities(
    int skillLineId, {
    int page = 1,
  }) async => stored == null
      ? const []
      : [
          BriefSkillLineAbilityEntity(
            id: stored!.id,
            skillLine: stored!.skillLine,
            spell: stored!.spell,
            spellNameZhCN: '炼金术',
          ),
        ];

  @override
  Future<SkillLineAbilityEntity?> getSkillLineAbility(
    SkillLineAbilityKey key,
  ) async => stored;

  @override
  Future<SkillLineAbilityKey> storeSkillLineAbility(
    SkillLineAbilityEntity entity,
  ) async {
    stored = entity;
    return SkillLineAbilityKey.fromEntity(entity);
  }

  @override
  Future<void> updateSkillLineAbility(
    SkillLineAbilityKey originalKey,
    SkillLineAbilityEntity entity,
  ) async {
    updatedOriginalKey = originalKey;
    updated = entity;
    stored = entity;
  }
}
