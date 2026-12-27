import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget wrap(Widget child) {
    return ShadApp(
      theme: FoxyTheme.light(),
      home: Scaffold(body: Center(child: child)),
    );
  }

  testWidgets('FoxyButton shows click cursor when enabled and invokes tap', (
    tester,
  ) async {
    var tapped = 0;
    await tester.pumpWidget(
      wrap(FoxyButton(onPressed: () => tapped++, child: const Text('保存'))),
    );

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(gesture.removePointer);
    await gesture.addPointer(location: Offset.zero);
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.byType(FoxyButton)));
    await tester.pump();

    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.click,
    );

    await tester.tap(find.byType(FoxyButton));
    await tester.pump();
    expect(tapped, 1);
  });

  testWidgets(
    'FoxyButton shows forbidden cursor and blocks tap when disabled across variants',
    (tester) async {
      var tapped = 0;
      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingSm,
            children: [
              FoxyButton(
                enabled: false,
                onPressed: () => tapped++,
                child: const Text('主按钮'),
              ),
              FoxyButton.outline(
                enabled: false,
                onPressed: () => tapped++,
                child: const Text('次按钮'),
              ),
              FoxyButton.ghost(
                enabled: false,
                onPressed: () => tapped++,
                child: const Text('幽灵按钮'),
              ),
              FoxyButton.destructive(
                enabled: false,
                size: FoxyButtonSize.sm,
                onPressed: () => tapped++,
                child: const Text('危险按钮'),
              ),
            ],
          ),
        ),
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();

      for (final label in ['主按钮', '次按钮', '幽灵按钮', '危险按钮']) {
        final finder = find.widgetWithText(FoxyButton, label);
        await gesture.moveTo(tester.getCenter(finder));
        await tester.pump();
        expect(
          RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
          SystemMouseCursors.forbidden,
        );

        await tester.tap(finder);
        await tester.pump();
      }
      expect(tapped, 0);
    },
  );

  testWidgets(
    'FoxyButton shows disabledTooltip only when disabled and hides it when enabled',
    (tester) async {
      await tester.pumpWidget(
        wrap(
          Column(
            mainAxisSize: MainAxisSize.min,
            spacing: FoxyTheme.spacingSm,
            children: [
              FoxyButton(
                enabled: false,
                disabledTooltip: '请先配置服务端目录',
                onPressed: () {},
                child: const Text('导出'),
              ),
              FoxyButton(
                enabled: true,
                disabledTooltip: '不应在启用态显示',
                onPressed: () {},
                child: const Text('可用'),
              ),
            ],
          ),
        ),
      );

      expect(find.text('请先配置服务端目录'), findsNothing);

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(gesture.removePointer);
      await gesture.addPointer(location: Offset.zero);
      await tester.pump();

      await gesture.moveTo(
        tester.getCenter(find.widgetWithText(FoxyButton, '导出')),
      );
      await tester.pumpAndSettle();
      expect(find.text('请先配置服务端目录'), findsOneWidget);

      await gesture.moveTo(
        tester.getCenter(find.widgetWithText(FoxyButton, '可用')),
      );
      await tester.pumpAndSettle();
      expect(find.text('请先配置服务端目录'), findsNothing);
      expect(find.text('不应在启用态显示'), findsNothing);
    },
  );
}
