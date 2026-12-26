import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';

void main() {
  for (final (name, columns) in [('detail', 4), ('dialog', 3)]) {
    testWidgets('$name rows preserve widths, alignment and focus order', (
      tester,
    ) async {
      final first = FocusNode();
      final second = FocusNode();
      addTearDown(first.dispose);
      addTearDown(second.dispose);
      final fields = [
        FoxyFormItem(
          label: '编号',
          child: TextField(focusNode: first),
        ),
        FoxyFormItem(
          label: '名称',
          child: TextField(focusNode: second),
        ),
      ];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 720,
              child: columns == 4
                  ? FoxyFormRow.detail(children: fields)
                  : FoxyFormRow.dialog(children: fields),
            ),
          ),
        ),
      );
      final width = (720 - (columns - 1) * FoxyTheme.spacingSm) / columns;
      final items = find.byType(FoxyFormItem);
      expect(tester.getSize(items.first).width, closeTo(width, 0.01));
      expect(tester.getSize(items.last).width, closeTo(width, 0.01));
      expect(
        tester.getTopLeft(items.last).dx,
        closeTo(width + FoxyTheme.spacingSm, 0.01),
      );
      expect(
        tester.getTopLeft(find.text('编号')).dy,
        tester.getTopLeft(find.text('名称')).dy,
      );

      first.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(second.hasFocus, isTrue);
    });
  }

  testWidgets('A changing dialog field keeps its column and siblings', (
    tester,
  ) async {
    final linked = ValueNotifier(false);
    addTearDown(linked.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FoxyFormRow.dialog(
            children: [
              ValueListenableBuilder<bool>(
                valueListenable: linked,
                builder: (_, value, _) => FoxyFormItem(
                  label: value ? '引用行标识' : '掉落物品',
                  child: const SizedBox(height: 32),
                ),
              ),
              const FoxyFormItem(label: '数量', child: SizedBox(height: 32)),
            ],
          ),
        ),
      ),
    );
    final position = tester.getTopLeft(find.text('数量'));
    expect(find.text('掉落物品'), findsOneWidget);
    linked.value = true;
    await tester.pump();
    expect(find.text('引用行标识'), findsOneWidget);
    expect(tester.getTopLeft(find.text('数量')), position);
  });

  test('Row constructors reject empty and overflowing field lists', () {
    const item = FoxyFormItem(child: SizedBox());
    expect(() => FoxyFormRow.detail(children: const []), throwsAssertionError);
    expect(
      () => FoxyFormRow.detail(children: List.filled(5, item)),
      throwsAssertionError,
    );
    expect(
      () => FoxyFormRow.dialog(children: List.filled(4, item)),
      throwsAssertionError,
    );
  });
}
