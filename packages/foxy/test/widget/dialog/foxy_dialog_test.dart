import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/dialog/foxy_dialog.dart';
import 'package:path/path.dart' as p;
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  Widget wrap(Widget Function(BuildContext) build) {
    return ShadApp(
      home: Scaffold(body: Builder(builder: (context) => build(context))),
    );
  }

  testWidgets('Dismissible FoxyDialog shows close icon and description', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        (context) => const FoxyDialog(
          title: '导出设置',
          description: '选择需要导出的内容。',
          child: SizedBox(height: 40),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('导出设置'), findsOneWidget);
    expect(find.text('选择需要导出的内容。'), findsOneWidget);
    expect(find.byIcon(LucideIcons.x), findsOneWidget);
    expect(find.byType(PopScope), findsNothing);
  });

  testWidgets('Non-dismissible FoxyDialog hides close icon and blocks pop', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        (context) => FoxyDialog(
          size: DialogSize.medium,
          title: '正在导入',
          dismissible: false,
          child: FoxyDialog.loadingPanel(
            context,
            label: '正在读取',
            detail: '当前版本 1.0.0',
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(LucideIcons.x), findsNothing);
    final popScope = tester.widget<PopScope>(find.byType(PopScope));
    expect(popScope.canPop, isFalse);
    expect(find.text('正在读取'), findsOneWidget);
    expect(find.text('当前版本 1.0.0'), findsOneWidget);
  });

  testWidgets('FoxyDialog.filterBar submits on Enter, Query, and Reset', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    var searchCount = 0;
    var resetCount = 0;

    await tester.pumpWidget(
      wrap(
        (context) => FoxyDialog(
          title: '选择项',
          child: FoxyDialog.filterBar(
            fields: [
              FoxyDialog.filterInput(
                controller: controller,
                placeholder: '名称或值',
                onSubmitted: () => searchCount++,
              ),
            ],
            onSearch: () => searchCount++,
            onReset: () {
              controller.clear();
              resetCount++;
            },
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.enterText(find.byType(EditableText), '火焰');
    await tester.pump();
    expect(searchCount, 0);

    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();
    expect(searchCount, 1);

    await tester.tap(find.widgetWithText(ShadButton, '查询'));
    await tester.pump();
    expect(searchCount, 2);

    await tester.tap(find.widgetWithText(ShadButton, '重置'));
    await tester.pump();
    expect(resetCount, 1);
    expect(controller.text, isEmpty);
  });

  testWidgets('FoxyDialog.sectionTitle marks header semantics', (tester) async {
    final handle = tester.ensureSemantics();
    try {
      await tester.pumpWidget(
        wrap((context) => FoxyDialog.sectionTitle(context, '需求条件')),
      );
      await tester.pump();

      final node = tester.getSemantics(find.text('需求条件'));
      expect(node.flagsCollection.isHeader, isTrue);
    } finally {
      handle.dispose();
    }
  });

  test(
    'Business code uses FoxyDialog instead of bare ShadDialog constructors',
    () {
      final libDir = _libDir();
      final allowed = {
        p.normalize(
          p.join(libDir.path, 'widget', 'dialog', 'foxy_dialog.dart'),
        ),
        p.normalize(
          p.join(libDir.path, 'widget', 'dialog', 'dialog_util.dart'),
        ),
        p.normalize(
          p.join(libDir.path, 'page', 'scaffold', 'quick_jump_dialog.dart'),
        ),
      };
      final bareShadDialog = RegExp(r'\bShadDialog\(');
      final offenders = <String>[];

      for (final file in libDir.listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        final normalized = p.normalize(file.path);
        if (allowed.contains(normalized)) continue;
        if (bareShadDialog.hasMatch(file.readAsStringSync())) {
          offenders.add(normalized);
        }
      }

      expect(
        offenders,
        isEmpty,
        reason: 'Use FoxyDialog or FoxyFormDialog instead of bare ShadDialog.',
      );
    },
  );

  test(
    'Page form dialogs do not wrap children in redundant width ConstrainedBox',
    () {
      final pageDir = Directory(p.join(_libDir().path, 'page'));
      final redundantBox = RegExp(
        r'ConstrainedBox\(\s*constraints:\s*(?:const\s+)?BoxConstraints\(\s*maxWidth:\s*(?:DialogUtil\.width|DialogSize\.large\.width|720)',
      );
      final offenders = <String>[];

      for (final file in pageDir.listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        final source = file.readAsStringSync();
        if (!source.contains('FoxyFormDialog(')) continue;
        if (redundantBox.hasMatch(source)) {
          offenders.add(p.normalize(file.path));
        }
      }

      expect(
        offenders,
        isEmpty,
        reason: 'FoxyFormDialog already enforces dialog width constraints.',
      );
    },
  );

  test(
    'ShadButton disables via enabled instead of conditional null onPressed',
    () {
      final libDir = _libDir();
      final shadButtonCall = RegExp(r'\bShadButton(?:\.\w+)?\(');
      final conditionalNullOnPressed = RegExp(
        r'onPressed:\s*[^,\)]*\?\s*(?:null\s*:|[^:,\)]+:\s*null\b)',
      );
      final offenders = <String>[];

      for (final file in libDir.listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        final source = file.readAsStringSync();
        for (final match in shadButtonCall.allMatches(source)) {
          final slice = _constructorSlice(source, match.end - 1);
          if (conditionalNullOnPressed.hasMatch(slice)) {
            offenders.add(p.normalize(file.path));
            break;
          }
        }
      }

      expect(
        offenders,
        isEmpty,
        reason:
            'Use ShadButton.enabled instead of conditional null onPressed so '
            'disabled visuals and cursors stay consistent.',
      );
    },
  );
}

/// Extracts the balanced parenthesized argument list starting at [openParen].
String _constructorSlice(String source, int openParen) {
  var depth = 0;
  for (var i = openParen; i < source.length; i++) {
    final codeUnit = source.codeUnitAt(i);
    if (codeUnit == 40) {
      depth++;
    } else if (codeUnit == 41) {
      depth--;
      if (depth == 0) return source.substring(openParen, i + 1);
    }
  }
  return source.substring(openParen);
}

Directory _libDir() {
  for (final candidate in ['lib', 'packages/foxy/lib']) {
    final dir = Directory(candidate);
    if (dir.existsSync()) return dir;
  }
  fail('Could not locate lib/ to run dialog consistency checks.');
}
