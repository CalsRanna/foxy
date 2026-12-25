import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/shell/page/more/more_page.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets('More filters live and distinguishes clear from reset', (
    tester,
  ) async {
    final state = FeatureStateViewModel(repository: FeatureRepository());
    final getIt = GetIt.instance;
    getIt.registerSingleton(state);
    getIt.registerSingleton(RouterFacade());
    getIt.registerFactory(() => MoreReadViewModel(state.allFeatures));
    addTearDown(() => getIt.reset());

    final creature = FeatureEntity(
      id: 1,
      name: '生物模板',
      description: 'NPC',
      icon: 'pawPrint',
      routerMenu: 'creatureTemplate',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
    final spell = creature.copyWith(
      id: 2,
      name: '法术',
      description: '技能',
      routerMenu: 'spell',
      category: 'dbc',
    );
    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: const Scaffold(body: MorePage()),
      ),
    );
    state.replaceFeatures([creature, spell]);
    await tester.pumpAndSettle();
    expect(find.text('生物模板'), findsOneWidget);
    expect(find.text('法术'), findsOneWidget);

    final input = find.byType(EditableText);
    await tester.enterText(input, ' npc ');
    await tester.pump();
    expect(find.text('法术'), findsNothing);
    expect(find.text('生物模板'), findsOneWidget);

    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.tap(find.text('查询'));
    await tester.tap(find.text('DBC'));
    await tester.pumpAndSettle();
    expect(find.text('没有匹配的模块'), findsOneWidget);

    await tester.tap(find.byIcon(LucideIcons.x));
    await tester.pumpAndSettle();
    expect(find.text('法术'), findsOneWidget);
    expect(find.text('生物模板'), findsNothing);

    await tester.enterText(input, '未知');
    await tester.tap(find.text('重置'));
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(input).controller.text, isEmpty);
    expect(find.text('生物模板'), findsOneWidget);
    expect(find.text('法术'), findsOneWidget);
  });
}
