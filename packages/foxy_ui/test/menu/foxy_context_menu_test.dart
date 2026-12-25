import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'FoxyContextMenu invokes only the delete callback when Delete is selected',
    (tester) async {
      var edited = 0;
      var copied = 0;
      var deleted = 0;

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          materialThemeBuilder: FoxyTheme.materialTheme,
          home: Scaffold(
            body: Builder(
              builder: (context) {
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

      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(deleted, 1);
      expect(edited, 0);
      expect(copied, 0);
    },
  );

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

  testWidgets(
    'FoxyContextMenu.showRecordActions disables Edit, Copy, and Delete while busy',
    (tester) async {
      var edited = 0;
      var copied = 0;
      var deleted = 0;
      var busy = true;

      await tester.pumpWidget(
        ShadApp(
          theme: FoxyTheme.light(),
          materialThemeBuilder: FoxyTheme.materialTheme,
          home: Scaffold(
            body: Builder(
              builder: (context) {
                return Center(
                  child: ShadButton(
                    onPressed: () => FoxyContextMenu.showRecordActions(
                      context: context,
                      position: const Offset(100, 100),
                      busy: busy,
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

      await tester.tap(find.text('编辑'), warnIfMissed: false);
      await tester.pumpAndSettle();
      await tester.tap(find.text('复制'), warnIfMissed: false);
      await tester.pumpAndSettle();
      await tester.tap(find.text('删除'), warnIfMissed: false);
      await tester.pumpAndSettle();

      expect(edited, 0);
      expect(copied, 0);
      expect(deleted, 0);

      FoxyContextMenu.dismiss();
      await tester.pumpAndSettle();

      // Reopen with busy=false and confirm Edit fires normally.
      busy = false;
      await tester.tap(find.text('打开菜单'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('编辑'));
      await tester.pumpAndSettle();
      expect(edited, 1);
    },
  );
}
