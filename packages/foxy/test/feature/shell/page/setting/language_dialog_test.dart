import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/page/setting/language_dialog.dart';
import 'package:foxy/shared/l10n/language_pack.dart';
import 'package:foxy/shared/state/language_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:path/path.dart' as p;
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  testWidgets(
    'preview truncates a large missing list and shows the remainder',
    (tester) async {
      final pack = LanguagePack.decode(
        _archive('huge', {'common.yaml': 'save: OK'}),
      );
      final missing = pack.report.missing;
      expect(missing.length, greaterThan(8000));

      await _pumpPreview(tester, pack);

      expect(find.text('缺少翻译'), findsOneWidget);
      final missingText = pack.report.missing.take(LanguageDialog.previewLimit);
      expect(find.textContaining(missing.first), findsOneWidget);
      expect(find.textContaining(missingText.last), findsOneWidget);
      expect(
        find.textContaining(missing.elementAt(LanguageDialog.previewLimit)),
        findsNothing,
      );
      expect(find.textContaining(missing.last), findsNothing);
      expect(
        find.textContaining(
          FoxyTexts.chinese.language.moreNotShown(
            missing.length - LanguageDialog.previewLimit,
          ),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('preview lists invalid entries with path, kind, and detail', (
    tester,
  ) async {
    final pack = LanguagePack.decode(
      _archive('issues', {
        'common.yaml': 'save: OK\nresults: "{bad}"\ncopy: "@common.cancel"',
        'extra.yaml': 'unknownKey: Value',
      }),
    );
    final issues = pack.report.issues;
    expect(issues, hasLength(3));

    await _pumpPreview(tester, pack);

    expect(find.text('无效词条'), findsOneWidget);
    for (final issue in issues) {
      expect(
        find.textContaining(
          '${issue.path} · ${issue.kind.name}: ${issue.detail}',
        ),
        findsOneWidget,
      );
    }
    expect(tester.takeException(), isNull);
  });
}

Uint8List _archive(String id, Map<String, String> files) {
  final archive = Archive()
    ..add(
      ArchiveFile.string(
        'manifest.yaml',
        'format: 1\nid: "$id"\nlocale: en-US\nname: "$id"\n',
      ),
    );
  for (final entry in files.entries) {
    archive.add(ArchiveFile.string(entry.key, entry.value));
  }
  return ZipEncoder().encodeBytes(archive);
}

Future<LanguageViewModel> _pumpPreview(
  WidgetTester tester,
  LanguagePack pack,
) async {
  final dir = Directory.systemTemp.createTempSync('foxy_language_dialog_');
  addTearDown(() => dir.deleteSync(recursive: true));
  final config = _Config(dir);
  final model = LanguageViewModel();
  tester.view.physicalSize = const Size(1280, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ShadApp(
      theme: FoxyTheme.light(),
      materialThemeBuilder: FoxyTheme.materialTheme,
      home: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: FoxyButton(
              onPressed: () => DialogUtil.show<void>(
                context: context,
                builder: (_) => LanguageDialog(
                  model: model,
                  config: config,
                  loadPack: () async => pack,
                ),
              ),
              child: const Text('打开语言'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('打开语言'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('选择并校验'));
  await tester.pumpAndSettle();
  return model;
}

class _Config extends ConfigUtil {
  final Directory root;
  _Config(this.root);
  @override
  String get configPath => p.join(root.path, 'config.yaml');
}
