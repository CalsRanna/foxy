import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/catalog/feature_repository.dart';
import 'package:foxy/app/catalog/feature_state_view_model.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/feature/shell/page/more/more_page.dart';
import 'package:foxy/feature/shell/view_model/more_read_view_model.dart';
import 'package:foxy/shared/ui/dialog/foxy_dialog.dart';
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

  Future<void> tap(WidgetTester tester, String label) async {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
  }

  testWidgets('More keeps the header and filters above the scrolling grid', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1000, 400);
    addTearDown(tester.view.reset);
    await pumpMore(tester);

    final header = find.byType(FoxyPageHeader);
    final filter = find.widgetWithText(ShadButton, '筛选');
    final filterRect = tester.getRect(filter);
    expect(
      tester.widget<ShadButton>(filter).variant,
      ShadButtonVariant.outline,
    );
    expect(filterRect.left, FoxyTheme.spacingLg);
    expect(
      filterRect.top,
      tester.getBottomLeft(header).dy + FoxyTheme.spacingLg,
    );
    expect(tester.getCenter(find.text('全部')).dy, filterRect.center.dy);
    expect(find.byType(EditableText), findsNothing);
    expect(find.byType(FoxyPagination), findsNothing);
    final firstItem = find.text('生物模板');
    final itemTop = tester.getTopLeft(firstItem).dy;
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -80));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(firstItem).dy, lessThan(itemTop));
    expect(tester.getRect(filter), filterRect);
    expect(tester.getTopLeft(header), Offset.zero);
    expect(
      tester.getSize(header).height,
      FoxyTheme.buttonSizeMd + 2 * FoxyTheme.spacingLg,
    );
  });

  testWidgets(
    'More applies a keyword on submit and removes it independently of the category',
    (tester) async {
      await pumpMore(tester);
      expect(find.text('生物模板'), findsOneWidget);
      expect(find.byIcon(RouterMenu.creatureTemplate.icon), findsOneWidget);
      expect(find.text('法术'), findsOneWidget);

      await tap(tester, '筛选');
      expect(find.text('筛选更多功能'), findsOneWidget);
      expect(find.widgetWithText(FoxyFormItem, '关键词'), findsOneWidget);
      expect(find.widgetWithText(ShadInput, '模块名称或说明'), findsOneWidget);
      final input = find.byType(EditableText);
      await tester.enterText(input, ' npc ');
      await tester.pump();
      expect(find.text('法术'), findsOneWidget);
      await tap(tester, '查询');
      expect(find.text('法术'), findsNothing);
      expect(find.text('生物模板'), findsOneWidget);
      final badge = find.widgetWithText(ShadButton, '关键词 npc');
      expect(tester.getCenter(badge).dy, tester.getCenter(find.text('筛选')).dy);

      await tap(tester, '筛选');
      expect(tester.widget<EditableText>(input).controller.text, 'npc');
      await tester.enterText(input, '法术');
      await tap(tester, '取消');
      expect(find.text('生物模板'), findsOneWidget);
      await tap(tester, 'DBC');
      expect(find.text('没有匹配的模块'), findsOneWidget);

      await tap(tester, '关键词 npc');
      expect(badge, findsNothing);
      expect(find.text('生物模板'), findsNothing);
      expect(find.text('法术'), findsOneWidget);
      await tap(tester, '全部');
      expect(find.text('生物模板'), findsOneWidget);
    },
  );

  testWidgets(
    'More opens the list shortcut and wraps conditions on narrow screens',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(480, 540);
      addTearDown(tester.view.reset);
      await pumpMore(tester);

      final modifier = Platform.isMacOS
          ? LogicalKeyboardKey.metaLeft
          : LogicalKeyboardKey.controlLeft;
      await tester.sendKeyDownEvent(modifier);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(modifier);
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsOneWidget);
      await tester.enterText(find.byType(EditableText), '法术');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      expect(find.byType(FoxyDialog), findsNothing);
      expect(find.text('生物模板'), findsNothing);
      expect(find.text('法术'), findsOneWidget);
      expect(
        tester.getTopLeft(find.widgetWithText(ShadButton, '关键词 法术')).dy,
        greaterThan(
          tester.getBottomLeft(find.widgetWithText(ShadButton, '筛选')).dy,
        ),
      );
    },
  );
}
