import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'FoxyContextMenu.showRecordActions styles Delete with destructive color',
    (tester) async {
      var edited = 0;
      var copied = 0;
      var deleted = 0;
      late Color destructiveColor;

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          materialThemeBuilder: FoxyTheme.materialTheme,
          home: Scaffold(
            body: Builder(
              builder: (context) {
                destructiveColor = FoxyTheme.colorsOf(context).destructive;
                return Center(
                  child: ShadButton(
                    onPressed: () => FoxyContextMenu.showRecordActions(
                      context: context,
                      position: const Offset(100, 100),
                      onEdit: () => edited++,
                      onCopy: () => copied++,
                      onDelete: () => deleted++,
                    ),
                    child: const Text('打开菜单'),
                  ),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('打开菜单'));
      await tester.pumpAndSettle();

      expect(find.text('编辑'), findsOneWidget);
      expect(find.text('复制'), findsOneWidget);
      expect(find.text('删除'), findsOneWidget);

      final deleteText = tester.widget<Text>(find.text('删除'));
      expect(deleteText.style?.color, destructiveColor);

      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(deleted, 1);
      expect(edited, 0);
      expect(copied, 0);
    },
  );

  testWidgets('FoxyDataTable applies single-line ellipsis to cell text', (
    tester,
  ) async {
    await tester.pumpWidget(
      ShadApp(
        home: Scaffold(
          body: FoxyDataTable<int>(
            rows: const [42],
            columns: [
              FoxyTableColumn.fixed(
                label: '编号',
                width: 120,
                cell: (_, value) => Text('$value'),
              ),
              FoxyTableColumn.flex(
                label: '名称',
                cell: (_, value) => Text('Item $value'),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final idContext = tester.element(find.text('42'));
    final nameContext = tester.element(find.text('Item 42'));
    final idDefault = DefaultTextStyle.of(idContext);
    final nameDefault = DefaultTextStyle.of(nameContext);

    expect(idDefault.maxLines, 1);
    expect(idDefault.overflow, TextOverflow.ellipsis);
    expect(nameDefault.maxLines, 1);
    expect(nameDefault.overflow, TextOverflow.ellipsis);
  });

  testWidgets(
    'FoxyContextMenu dismisses on Escape and replaces any previously open menu',
    (tester) async {
      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          materialThemeBuilder: FoxyTheme.materialTheme,
          home: Scaffold(
            body: Builder(
              builder: (context) => Row(
                children: [
                  ShadButton(
                    onPressed: () => FoxyContextMenu.show(
                      context: context,
                      position: const Offset(100, 100),
                      items: [
                        ShadContextMenuItem(
                          onPressed: () {},
                          child: const Text('菜单项 A'),
                        ),
                      ],
                    ),
                    child: const Text('打开菜单 A'),
                  ),
                  ShadButton(
                    onPressed: () => FoxyContextMenu.show(
                      context: context,
                      position: const Offset(200, 100),
                      items: [
                        ShadContextMenuItem(
                          onPressed: () {},
                          child: const Text('菜单项 B'),
                        ),
                      ],
                    ),
                    child: const Text('打开菜单 B'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('打开菜单 A'));
      await tester.pumpAndSettle();
      expect(find.text('菜单项 A'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('菜单项 A'), findsNothing);

      // Opening menu B while menu A is active replaces menu A.
      await tester.tap(find.text('打开菜单 A'));
      await tester.pumpAndSettle();
      expect(find.text('菜单项 A'), findsOneWidget);

      FoxyContextMenu.show(
        context: tester.element(find.text('打开菜单 B')),
        position: const Offset(200, 100),
        items: [
          ShadContextMenuItem(onPressed: () {}, child: const Text('菜单项 B')),
        ],
      );
      await tester.pumpAndSettle();
      expect(find.text('菜单项 A'), findsNothing);
      expect(find.text('菜单项 B'), findsOneWidget);

      FoxyContextMenu.dismiss();
      await tester.pumpAndSettle();
      expect(find.text('菜单项 B'), findsNothing);
    },
  );
}
