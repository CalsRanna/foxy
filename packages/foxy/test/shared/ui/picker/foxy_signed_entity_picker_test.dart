import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/creature/entity/creature_template_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_template_repository.dart';
import 'package:foxy/feature/game_data/quest/picker/signed_entity_sources.dart';
import 'package:foxy/feature/game_data/world/entity/game_object_template_entity.dart';
import 'package:foxy/feature/game_data/world/repository/game_object_template_repository.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_signed_entity_picker.dart';
import 'package:foxy/shared/ui/picker/signed_entity_source.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    GetIt.instance.registerSingleton<CreatureTemplateRepository>(
      _FakeCreatureRepository(),
    );
    GetIt.instance.registerSingleton<GameObjectTemplateRepository>(
      _FakeGameObjectRepository(),
    );
  });

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'an open picker translates its sources and preserves database names',
    (tester) async {
      final controller = IntFieldController()..init(0);
      final edition = ValueNotifier(FoxyTexts.chinese);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        controller.dispose();
        edition.dispose();
      });
      await tester.pumpWidget(
        ValueListenableBuilder(
          valueListenable: edition,
          builder: (_, texts, child) =>
              FoxyTextScope(texts: texts, child: child!),
          child: _wrap(
            Builder(
              builder: (context) => FoxyFormItem(
                label: context.t.common.fields.name,
                child: FoxySignedEntityPicker(
                  controller: controller,
                  positiveSource: SignedEntitySources.creature,
                  negativeSource: SignedEntitySources.gameObject,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      expect(find.text('生物模板'), findsOneWidget);
      expect(find.text('名称选择器'), findsOneWidget);
      edition.value = FoxyTexts.english;
      await tester.pumpAndSettle();
      expect(find.text('Name picker'), findsOneWidget);
      expect(find.text('Creature template'), findsOneWidget);
      expect(find.text('Game object template'), findsOneWidget);
      expect(find.text('某某生物'), findsOneWidget);
      edition.value = LanguageEdition.community('en-US', {
        'metadata.yaml': 'menu:\n  creatureTemplateTitle: NPCs\n  gameObjectTemplateTitle: Objects',
      }).texts;
      await tester.pumpAndSettle();
      expect(find.text('NPCs'), findsOneWidget);
      expect(find.text('Objects'), findsOneWidget);
      expect(find.text('某某生物'), findsOneWidget);
      expect(controller.collect(), 0);
    },
  );

  testWidgets(
    'List and count share a filter snapshot and update together after both complete',
    (tester) async {
      final controller = IntFieldController()..init(123);
      final pending = <Completer<List<SignedEntityBrief>>>[];
      final pendingCounts = <Completer<int>>[];
      final listQueries = <(int, String)>[];
      final countQueries = <(int, String)>[];
      final source = SignedEntitySource(
        title: FoxyMessage.literal('选择实体'),
        errorLabel: FoxyMessage.literal('查询失败'),
        fetch: (page, id, name) {
          listQueries.add((id, name));
          final result = Completer<List<SignedEntityBrief>>();
          pending.add(result);
          return result.future;
        },
        count: (id, name) {
          countQueries.add((id, name));
          final result = Completer<int>();
          pendingCounts.add(result);
          return result.future;
        },
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        controller.dispose();
      });
      await tester.pumpWidget(
        _wrap(
          FoxySignedEntityPicker(
            controller: controller,
            positiveSource: source,
            negativeSource: source,
          ),
        ),
      );
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(listQueries, [(123, '')]);
      expect(countQueries, listQueries);
      final filters = find.descendant(
        of: find.byType(ShadDialog),
        matching: find.byType(EditableText),
      );
      await tester.enterText(filters.at(0), '456');
      await tester.enterText(filters.at(1), '第二次条件');
      pendingCounts[0].complete(1);
      await tester.pump();
      pending[0].complete(const [SignedEntityBrief(id: 123, name: '第一条')]);
      await tester.pumpAndSettle();

      expect(listQueries, [(123, '')]);
      expect(countQueries, [(123, '')]);
      expect(find.text('第一条'), findsOneWidget);

      await tester.tap(find.text('查询'));
      await tester.pump();
      expect(listQueries, [(123, ''), (456, '第二次条件')]);
      expect(countQueries, listQueries);
      await tester.enterText(filters.at(0), '789');
      await tester.enterText(filters.at(1), '尚未查询的草稿');
      pending[1].complete(const [SignedEntityBrief(id: 456, name: '第二条')]);
      await tester.pump();
      expect(find.text('第二条'), findsNothing);
      pendingCounts[1].complete(1);
      await tester.pumpAndSettle();

      expect(listQueries, [(123, ''), (456, '第二次条件')]);
      expect(countQueries, listQueries);
      expect(find.text('第二条'), findsOneWidget);
      expect(find.text('第一条'), findsNothing);
    },
  );

  testWidgets(
    'An empty value opens the creature picker and selection writes a positive ID',
    (tester) async {
      final controller = IntFieldController()..init(0);

      await tester.pumpWidget(
        _wrap(
          FoxySignedEntityPicker(
            controller: controller,
            positiveSource: SignedEntitySources.creature,
            negativeSource: SignedEntitySources.gameObject,
          ),
        ),
      );

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<FoxySegmentedControl<bool>>(
              find.byType(FoxySegmentedControl<bool>),
            )
            .value,
        isTrue,
      );
      expect(find.text('选择后写入正值'), findsOneWidget);

      await tester.tap(find.text('某某生物'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      expect(controller.collect(), 2034);
    },
  );

  testWidgets(
    'A negative value opens the game object picker and selection writes a negative ID',
    (tester) async {
      final controller = IntFieldController()..init(-300);

      await tester.pumpWidget(
        _wrap(
          FoxySignedEntityPicker(
            controller: controller,
            positiveSource: SignedEntitySources.creature,
            negativeSource: SignedEntitySources.gameObject,
          ),
        ),
      );

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<FoxySegmentedControl<bool>>(
              find.byType(FoxySegmentedControl<bool>),
            )
            .value,
        isFalse,
      );
      expect(find.text('选择后写入负值'), findsOneWidget);

      await tester.tap(find.text('某某门'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();

      expect(controller.collect(), -555);
    },
  );

  testWidgets(
    'Zero, positive, and negative initial values can switch sources under field title and search after switching',
    (tester) async {
      final creatureQueries = <(int, String)>[];
      final goQueries = <(int, String)>[];
      final positiveSource = SignedEntitySource(
        title: FoxyMessage.literal('生物模板'),
        errorLabel: FoxyMessage.literal('搜索生物模板失败'),
        fetch: (_, id, name) async {
          creatureQueries.add((id, name));
          if (name.contains('狼')) {
            return const [SignedEntityBrief(id: 299, name: '年轻的狼')];
          }
          return const [SignedEntityBrief(id: 2034, name: '某某生物')];
        },
        count: (_, _) async => 1,
      );
      final negativeSource = SignedEntitySource(
        title: FoxyMessage.literal('游戏对象模板'),
        errorLabel: FoxyMessage.literal('搜索游戏对象模板失败'),
        fetch: (_, id, name) async {
          goQueries.add((id, name));
          if (name.contains('草')) {
            return const [SignedEntityBrief(id: 1617, name: '银叶草')];
          }
          return const [SignedEntityBrief(id: 555, name: '某某门')];
        },
        count: (_, _) async => 1,
      );

      final controller = IntFieldController()..init(0);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        controller.dispose();
      });
      await tester.pumpWidget(
        _wrap(
          FoxyFormItem(
            label: '生物或物体 1',
            child: FoxySignedEntityPicker(
              controller: controller,
              positiveSource: positiveSource,
              negativeSource: negativeSource,
            ),
          ),
        ),
      );

      // 1. Initial value 0 -> defaults to positive, switch to negative, search, confirm negative.
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      expect(find.text('生物或物体 1选择器'), findsOneWidget);
      expect(find.text('生物模板'), findsOneWidget);
      expect(find.text('游戏对象模板'), findsOneWidget);
      expect(find.text('选择后写入正值'), findsOneWidget);
      // Source switcher sits inline right after the dialog title on the same row.
      final titleRect = tester.getRect(find.text('生物或物体 1选择器'));
      final switcherRect = tester.getRect(
        find.byType(FoxySegmentedControl<bool>),
      );
      expect(switcherRect.left, greaterThanOrEqualTo(titleRect.right));
      expect((switcherRect.center.dy - titleRect.center.dy).abs(), lessThan(6));
      expect(creatureQueries, [(0, '')]);

      await tester.tap(find.text('游戏对象模板'));
      await tester.pumpAndSettle();
      expect(find.text('选择后写入负值'), findsOneWidget);
      expect(goQueries, [(0, '')]);
      expect(find.text('某某门'), findsOneWidget);

      final filters = find.descendant(
        of: find.byType(ShadDialog),
        matching: find.byType(EditableText),
      );
      await tester.enterText(filters.at(1), '草');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(goQueries, [(0, ''), (0, '草')]);
      expect(find.text('银叶草'), findsOneWidget);

      await tester.tap(find.text('银叶草'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(controller.collect(), -1617);

      // 2. Initial negative value -> opens negative, switch to positive clears prefilled id, search, confirm positive.
      creatureQueries.clear();
      goQueries.clear();
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      expect(find.text('选择后写入负值'), findsOneWidget);
      expect(goQueries, [(1617, '')]);

      await tester.tap(find.text('生物模板'));
      await tester.pumpAndSettle();
      expect(find.text('选择后写入正值'), findsOneWidget);
      expect(creatureQueries, [(0, '')]);
      expect(
        tester.widget<EditableText>(filters.at(0)).controller.text,
        isEmpty,
      );

      await tester.enterText(filters.at(1), '狼');
      await tester.tap(find.widgetWithText(ShadButton, '查询'));
      await tester.pumpAndSettle();
      expect(creatureQueries, [(0, ''), (0, '狼')]);
      await tester.tap(find.text('年轻的狼'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(controller.collect(), 299);

      // 3. Initial positive value -> switch to negative, select, then cancel keeps original positive value.
      creatureQueries.clear();
      goQueries.clear();
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pumpAndSettle();
      expect(creatureQueries, [(299, '')]);
      await tester.tap(find.text('游戏对象模板'));
      await tester.pumpAndSettle();
      expect(goQueries, [(0, '')]);
      await tester.tap(find.text('某某门'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '取消'));
      await tester.pumpAndSettle();
      expect(controller.collect(), 299);
    },
  );

  testWidgets(
    'Rapid source switching ignores late results from superseded source requests',
    (tester) async {
      final positivePending = <Completer<List<SignedEntityBrief>>>[];
      final negativePending = <Completer<List<SignedEntityBrief>>>[];
      final positiveSource = SignedEntitySource(
        title: FoxyMessage.literal('生物模板'),
        errorLabel: FoxyMessage.literal('搜索生物模板失败'),
        fetch: (_, _, _) {
          final c = Completer<List<SignedEntityBrief>>();
          positivePending.add(c);
          return c.future;
        },
        count: (_, _) async => 1,
      );
      final negativeSource = SignedEntitySource(
        title: FoxyMessage.literal('游戏对象模板'),
        errorLabel: FoxyMessage.literal('搜索游戏对象模板失败'),
        fetch: (_, _, _) {
          final c = Completer<List<SignedEntityBrief>>();
          negativePending.add(c);
          return c.future;
        },
        count: (_, _) async => 1,
      );

      final controller = IntFieldController()..init(0);
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox());
        controller.dispose();
      });
      await tester.pumpWidget(
        _wrap(
          FoxyFormItem(
            label: '生物或物体 1',
            child: FoxySignedEntityPicker(
              controller: controller,
              positiveSource: positiveSource,
              negativeSource: negativeSource,
            ),
          ),
        ),
      );

      // Open on positive (P0 pending), immediately switch to negative (N0 pending).
      await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(positivePending.length, 1);

      await tester.tap(find.text('游戏对象模板'));
      await tester.pump();
      expect(negativePending.length, 1);

      // Complete N0 first, then stale P0 arrives late and must be ignored.
      negativePending[0].complete(const [
        SignedEntityBrief(id: 555, name: '某某门'),
      ]);
      await tester.pumpAndSettle();
      expect(find.text('某某门'), findsOneWidget);

      positivePending[0].complete(const [
        SignedEntityBrief(id: 2034, name: '延迟返回的生物'),
      ]);
      await tester.pumpAndSettle();
      expect(find.text('某某门'), findsOneWidget);
      expect(find.text('延迟返回的生物'), findsNothing);

      // Switch back to positive (P1), then quickly back to negative (N1); stale P1 error is ignored.
      await tester.tap(find.text('生物模板'));
      await tester.pump();
      expect(positivePending.length, 2);
      await tester.tap(find.text('游戏对象模板'));
      await tester.pump();
      expect(negativePending.length, 2);

      positivePending[1].completeError(StateError('stale failure'));
      await tester.pump();
      negativePending[1].complete(const [
        SignedEntityBrief(id: 777, name: '最新物体'),
      ]);
      await tester.pumpAndSettle();
      expect(find.text('最新物体'), findsOneWidget);
      await tester.tap(find.text('最新物体'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ShadButton, '确定'));
      await tester.pumpAndSettle();
      expect(controller.collect(), -777);
    },
  );

  testWidgets('Empty results show the empty state without pagination', (
    tester,
  ) async {
    final controller = IntFieldController()..init(0);
    final source = SignedEntitySource(
      title: FoxyMessage.literal('选择实体'),
      errorLabel: FoxyMessage.literal('查询失败'),
      fetch: (_, _, _) async => const [],
      count: (_, _) async => 0,
    );
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    });
    await tester.pumpWidget(
      _wrap(
        FoxySignedEntityPicker(
          controller: controller,
          positiveSource: source,
          negativeSource: source,
        ),
      ),
    );
    await tester.tap(find.byIcon(HugeIcons.strokeRoundedSearch01));
    await tester.pumpAndSettle();

    expect(find.text('暂无数据'), findsOneWidget);
    expect(find.byType(FoxyPagination), findsNothing);
  });
}

Widget _wrap(Widget child) {
  return ShadApp(
    theme: FoxyTheme.light(),
    materialThemeBuilder: FoxyTheme.materialTheme,
    home: Scaffold(body: child),
  );
}

class _FakeCreatureRepository extends CreatureTemplateRepository {
  @override
  Future<int> countCreatureTemplates({CreatureTemplateFilter? filter}) async =>
      1;

  @override
  Future<List<BriefCreatureTemplateEntity>> getBriefCreatureTemplates({
    int page = 1,
    CreatureTemplateFilter? filter,
  }) async => const [BriefCreatureTemplateEntity(entry: 2034, name: '某某生物')];
}

class _FakeGameObjectRepository extends GameObjectTemplateRepository {
  @override
  Future<int> countGameObjectTemplates({
    GameObjectTemplateFilter? filter,
  }) async => 1;

  @override
  Future<List<BriefGameObjectTemplateEntity>> getBriefGameObjectTemplates({
    int page = 1,
    GameObjectTemplateFilter? filter,
  }) async => const [BriefGameObjectTemplateEntity(entry: 555, name: '某某门')];
}
