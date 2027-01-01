import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/more/more_page.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Future<void> pumpMore(WidgetTester tester) async {
    final state = FeatureStateViewModel(repository: FeatureRepository());
    final getIt = GetIt.instance;
    getIt.registerSingleton(state);
    getIt.registerSingleton(RouterFacade());
    getIt.registerFactory(() => MoreReadViewModel(state.allFeatures));
    addTearDown(() => getIt.reset());

    final creature = FeatureEntity(menu: RouterMenu.creatureTemplate);
    final spell = FeatureEntity(menu: RouterMenu.spell);
    await tester.pumpWidget(
      ShadApp(
        theme: FoxyTheme.light(),
        home: const Scaffold(body: MorePage()),
      ),
    );
    state.replaceFeatures([creature, spell]);
    await tester.pumpAndSettle();
  }

  testWidgets('More keeps the header and search above the scrolling grid', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 400);
    addTearDown(tester.view.reset);
    await pumpMore(tester);

    final header = find.byType(FoxyPageHeader);
    final search = find.byType(EditableText);
    final searchTop = tester.getTopLeft(search).dy;
    final firstItem = find.text('生物模板');
    final itemTop = tester.getTopLeft(firstItem).dy;
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -80));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(firstItem).dy, lessThan(itemTop));
    expect(tester.getTopLeft(search).dy, searchTop);
    expect(tester.getTopLeft(header), Offset.zero);
    expect(
      tester.getSize(header).height,
      FoxyTheme.buttonSizeMd + 2 * FoxyTheme.spacingLg,
    );
  });

  testWidgets('More filters live and resets search and category', (
    tester,
  ) async {
    await pumpMore(tester);
    expect(find.text('生物模板'), findsOneWidget);
    expect(find.byIcon(RouterMenu.creatureTemplate.icon), findsOneWidget);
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

    await tester.tap(find.text('重置'));
    await tester.pumpAndSettle();
    expect(tester.widget<EditableText>(input).controller.text, isEmpty);
    expect(find.text('生物模板'), findsOneWidget);
    expect(find.text('法术'), findsOneWidget);
  });
}
