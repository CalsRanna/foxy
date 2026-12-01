import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_widget/foxy_widget.dart';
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
          home: Scaffold(
            body: Builder(
              builder: (context) {
                destructiveColor = ShadTheme.of(context)
                    .colorScheme
                    .destructive;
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

  testWidgets('FoxyDataTable applies monospace style to mono columns', (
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
                mono: true,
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

    expect(idDefault.style.fontFamily, 'monospace');
    expect(idDefault.maxLines, 1);
    expect(idDefault.overflow, TextOverflow.ellipsis);
    expect(nameDefault.style.fontFamily, isNot('monospace'));
    expect(nameDefault.maxLines, 1);
    expect(nameDefault.overflow, TextOverflow.ellipsis);
  });
}
