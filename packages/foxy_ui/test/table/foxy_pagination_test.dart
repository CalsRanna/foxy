import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'Four-digit page numbers are fully visible and keep their width when selected',
    (tester) async {
      var page = 999;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: StatefulBuilder(
                builder: (context, setState) => FoxyPagination(
                  page: page,
                  pageSize: 1,
                  total: 1234,
                  onChange: (value) => setState(() => page = value),
                ),
              ),
            ),
          ),
        ),
      );

      for (final label in ['999', '1000', '1234']) {
        final text = find.text(label);
        final paragraph = tester.renderObject<RenderParagraph>(text);
        expect(
          paragraph.size.width,
          greaterThanOrEqualTo(paragraph.getMaxIntrinsicWidth(double.infinity)),
        );
      }

      final pageLabel = find.text('1000');
      final pageButton = find
          .ancestor(of: pageLabel, matching: find.byType(GestureDetector))
          .first;
      final width = tester.getSize(pageButton).width;
      await tester.tap(pageLabel);
      await tester.pump();

      expect(page, 1000);
      expect(tester.getSize(pageButton).width, width);
    },
  );

  testWidgets(
    'Shows total count, jumps to clamped page on submit, and fits inside 672px dialog width',
    (tester) async {
      var page = 1;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: StatefulBuilder(
                builder: (context, setState) => FoxyPagination(
                  page: page,
                  pageSize: 50,
                  total: 1234,
                  onChange: (value) => setState(() => page = value),
                ),
              ),
            ),
          ),
        ),
      );

      expect(find.text('共 1234 条'), findsOneWidget);
      expect(find.text('跳至'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '12');
      await tester.testTextInput.receiveAction(TextInputAction.go);
      await tester.pump();
      expect(page, 12);

      // Clamps out-of-range page input to max page count (25).
      await tester.enterText(find.byType(TextField), '999');
      await tester.testTextInput.receiveAction(TextInputAction.go);
      await tester.pump();
      expect(page, 25);

      // Worst-case 4-digit page numbers + 6-digit total + jumper fits inside
      // DialogUtil.width (720) minus default dialog padding (48) = 672px.
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 672,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FoxyPagination(
                    page: 1000,
                    pageSize: 50,
                    total: 100000,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('共 100000 条'), findsOneWidget);
      expect(find.text('跳至'), findsOneWidget);
    },
  );

  testWidgets('Renders quick jumper in ShadApp without a Material ancestor', (
    tester,
  ) async {
    var page = 1;
    await tester.pumpWidget(
      ShadApp(
        home: Center(
          child: StatefulBuilder(
            builder: (context, setState) => FoxyPagination(
              page: page,
              pageSize: 50,
              total: 1000,
              onChange: (value) => setState(() => page = value),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    await tester.enterText(find.byType(TextField), '7');
    await tester.testTextInput.receiveAction(TextInputAction.go);
    await tester.pump();
    expect(page, 7);
  });

  testWidgets('Does not overflow horizontally in narrow containers', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: FoxyPagination(page: 1000, pageSize: 50, total: 100000),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Compact mode omits total count, supports arrow/input navigation, and stays under 200px',
    (tester) async {
      var page = 1;
      await tester.pumpWidget(
        ShadApp(
          home: Center(
            child: StatefulBuilder(
              builder: (context, setState) => FoxyPagination(
                page: page,
                pageSize: 50,
                total: 100000,
                compact: true,
                onChange: (value) => setState(() => page = value),
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('共 100000 条'), findsNothing);
      expect(find.text('/ 2000'), findsOneWidget);
      expect(tester.getSize(find.byType(FoxyPagination)).width, lessThan(200));

      await tester.tap(find.byIcon(HugeIcons.strokeRoundedArrowRight01));
      await tester.pump();
      expect(page, 2);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        '2',
      );

      await tester.enterText(find.byType(TextField), '9999');
      await tester.testTextInput.receiveAction(TextInputAction.go);
      await tester.pump();
      expect(page, 2000);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        '2000',
      );

      // Unsubmitted edit reverts to the active page on blur.
      await tester.enterText(find.byType(TextField), '42');
      await tester.pump();
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      expect(page, 2000);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        '2000',
      );
    },
  );

  testWidgets(
    'Ignores taps on the active page and exposes semantic labels for arrow controls',
    (tester) async {
      final changes = <int>[];
      await tester.pumpWidget(
        ShadApp(
          home: Center(
            child: FoxyPagination(
              page: 2,
              pageSize: 10,
              total: 50,
              onChange: changes.add,
            ),
          ),
        ),
      );

      await tester.tap(find.text('2'));
      await tester.pump();
      expect(changes, isEmpty);

      expect(find.bySemanticsLabel('上一页'), findsOneWidget);
      expect(find.bySemanticsLabel('下一页'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('下一页'));
      await tester.pump();
      expect(changes, [3]);
    },
  );

  testWidgets(
    'Active page tile uses soft tinted fill without an outline border when unfocused',
    (tester) async {
      final dark = FoxyTheme.dark(preset: FoxyThemePreset.orgrimmar);
      final material = FoxyTheme.buildMaterialTheme(
        dark,
        preset: FoxyThemePreset.orgrimmar,
      );
      final colors = FoxyTheme.colorsFor(
        FoxyThemePreset.orgrimmar,
        Brightness.dark,
      );

      await tester.pumpWidget(
        ShadTheme(
          data: dark,
          child: Theme(
            data: material,
            child: const Directionality(
              textDirection: TextDirection.ltr,
              child: Center(
                child: FoxyPagination(page: 2, pageSize: 10, total: 50),
              ),
            ),
          ),
        ),
      );

      final container = tester.widget<Container>(
        find
            .ancestor(of: find.text('2'), matching: find.byType(Container))
            .first,
      );
      final decoration = container.decoration! as BoxDecoration;
      expect(
        decoration.color,
        colors.primary.withValues(alpha: FoxyTheme.alphaSubtle),
      );
      expect(decoration.border, Border.all(color: FoxyTheme.transparent));
    },
  );

  testWidgets('Disabled pagination navigation tile uses forbidden cursor', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: FoxyPagination(page: 1, pageSize: 10, total: 50)),
        ),
      ),
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.bySemanticsLabel('上一页')));
    await tester.pump();

    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.forbidden,
    );
  });
}
