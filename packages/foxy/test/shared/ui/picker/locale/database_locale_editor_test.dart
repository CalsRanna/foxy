import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/shared/ui/picker/locale/database_locale_editor.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Adding a row from empty state focuses the new locale input for direct typing',
    (tester) async {
      await tester.pumpWidget(
        _wrap(
          DatabaseLocaleEditor(
            title: '名称',
            entry: 1,
            fields: const ['locale', 'name'],
            fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
            initialRows: const [],
            onSave: (_) async {},
          ),
        ),
      );

      expect(find.text('暂无多语言数据，点击添加按钮新增'), findsOneWidget);

      await tester.tap(find.widgetWithText(ShadButton, '添加'));
      await tester.pumpAndSettle();

      final inputs = find.descendant(
        of: find.byType(DatabaseLocaleEditor),
        matching: find.byType(ShadInput),
      );
      expect(inputs, findsNWidgets(2));

      final localeInput = tester.widget<ShadInput>(inputs.at(0));
      expect(localeInput.focusNode?.hasFocus, isTrue);

      tester.testTextInput.enterText('deDE');
      await tester.pump();
      expect(localeInput.controller?.text, 'deDE');
    },
  );

  testWidgets(
    'Adding a row in an overflowing list scrolls it into view and focuses it for direct typing',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final initialRows = _buildRows(20);

      await tester.pumpWidget(
        _wrap(
          DatabaseLocaleEditor(
            title: '名称',
            entry: 1,
            fields: const ['locale', 'name'],
            fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
            initialRows: initialRows,
            onSave: (_) async {},
          ),
        ),
      );

      final listFinder = find.descendant(
        of: find.byType(DatabaseLocaleEditor),
        matching: find.byType(ListView),
      );
      final listView = tester.widget<ListView>(listFinder);
      final scrollController = listView.controller!;
      expect(scrollController.offset, 0);
      expect(scrollController.position.maxScrollExtent, greaterThan(0));

      await tester.tap(find.widgetWithText(ShadButton, '添加'));
      await tester.pumpAndSettle();

      expect(
        scrollController.offset,
        closeTo(scrollController.position.maxScrollExtent, 1.0),
      );

      final newLocaleFinder = _findEmptyLocaleInput();
      expect(newLocaleFinder, findsOneWidget);
      final listRect = tester.getRect(listFinder);
      final inputRect = tester.getRect(newLocaleFinder);
      expect(inputRect.top, greaterThanOrEqualTo(listRect.top));
      expect(inputRect.bottom, lessThanOrEqualTo(listRect.bottom + 1.0));

      final newLocaleInput = tester.widget<ShadInput>(newLocaleFinder);
      expect(newLocaleInput.focusNode?.hasFocus, isTrue);

      tester.testTextInput.enterText('koKR');
      await tester.pump();
      expect(newLocaleInput.controller?.text, 'koKR');
    },
  );

  testWidgets(
    'Adding a row respects disableAnimations and still reveals and focuses the new row',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final initialRows = _buildRows(20);

      await tester.pumpWidget(
        _wrap(
          DatabaseLocaleEditor(
            title: '名称',
            entry: 1,
            fields: const ['locale', 'name'],
            fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
            initialRows: initialRows,
            onSave: (_) async {},
          ),
          disableAnimations: true,
        ),
      );

      await tester.tap(find.widgetWithText(ShadButton, '添加'));
      await tester.pumpAndSettle();

      final listFinder = find.descendant(
        of: find.byType(DatabaseLocaleEditor),
        matching: find.byType(ListView),
      );
      final scrollController = tester.widget<ListView>(listFinder).controller!;
      expect(
        scrollController.offset,
        closeTo(scrollController.position.maxScrollExtent, 1.0),
      );

      final newLocaleFinder = _findEmptyLocaleInput();
      expect(newLocaleFinder, findsOneWidget);
      final newLocaleInput = tester.widget<ShadInput>(newLocaleFinder);
      expect(newLocaleInput.focusNode?.hasFocus, isTrue);

      tester.testTextInput.enterText('esES');
      await tester.pump();
      expect(newLocaleInput.controller?.text, 'esES');
    },
  );

  testWidgets(
    'Disposing the editor right after adding a row or mid-scroll throws no async exceptions',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final initialRows = _buildRows(20);

      // Case 1: unmount before the post-frame callback fires.
      await tester.pumpWidget(
        _wrap(
          DatabaseLocaleEditor(
            title: '名称',
            entry: 1,
            fields: const ['locale', 'name'],
            fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
            initialRows: initialRows,
            onSave: (_) async {},
          ),
        ),
      );
      await tester.tap(find.widgetWithText(ShadButton, '添加'));
      await tester.pumpWidget(_wrap(const SizedBox.shrink()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Case 2: unmount mid-scroll animation.
      await tester.pumpWidget(
        _wrap(
          DatabaseLocaleEditor(
            title: '名称',
            entry: 1,
            fields: const ['locale', 'name'],
            fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
            initialRows: initialRows,
            onSave: (_) async {},
          ),
        ),
      );
      await tester.tap(find.widgetWithText(ShadButton, '添加'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pumpWidget(_wrap(const SizedBox.shrink()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Adding rows twice rapidly focuses the latest added row without errors',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _wrap(
          DatabaseLocaleEditor(
            title: '名称',
            entry: 1,
            fields: const ['locale', 'name'],
            fieldLabels: [FoxyMessage.literal('语言'), FoxyMessage.literal('名称')],
            initialRows: _buildRows(20),
            onSave: (_) async {},
          ),
        ),
      );

      final addButton = find.widgetWithText(ShadButton, '添加');
      await tester.tap(addButton);
      await tester.pump(const Duration(milliseconds: 30));
      await tester.tap(addButton);
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final emptyLocaleInputs = _findEmptyLocaleInput();
      expect(emptyLocaleInputs, findsNWidgets(2));
      final latestInput = tester.widget<ShadInput>(emptyLocaleInputs.last);
      expect(latestInput.focusNode?.hasFocus, isTrue);

      tester.testTextInput.enterText('ruRU');
      await tester.pump();
      expect(latestInput.controller?.text, 'ruRU');
    },
  );
}

List<DatabaseLocaleRow> _buildRows(int count) {
  return [
    for (var index = 0; index < count; index++)
      DatabaseLocaleRow.persisted({
        'locale': 'loc$index',
        'name': 'Name $index',
      }),
  ];
}

Finder _findEmptyLocaleInput() {
  return find.descendant(
    of: find.byType(DatabaseLocaleEditor),
    matching: find.byWidgetPredicate(
      (widget) =>
          widget is ShadInput &&
          widget.placeholder != null &&
          widget.controller?.text == '',
    ),
  );
}

Widget _wrap(Widget child, {bool disableAnimations = false}) {
  return ShadApp(
    navigatorKey: FoxyRouter.router.navigatorKey,
    builder: (context, appChild) {
      if (!disableAnimations) return appChild!;
      return MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: true),
        child: appChild!,
      );
    },
    home: Scaffold(body: Center(child: child)),
  );
}
