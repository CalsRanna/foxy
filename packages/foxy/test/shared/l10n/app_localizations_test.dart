import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/foxy_app.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('feedback uses the active edition including placeholders', () {
    final edition = LanguageEdition.community('en-US', {
      'feedback.yaml': 'dialogTitle: Report\nerrorLogIncluded: "Logs ({count})"\ncopyFailed: "Error: {wrong}"',
    });
    final custom = edition.texts;
    expect(custom.feedback.dialogTitle, 'Report');
    expect(custom.feedback.errorLogIncluded(4), 'Logs (4)');
    expect(custom.feedback.copyFailed('user {input}'), '复制反馈内容失败：user {input}');
    expect(edition.report.invalid, ['feedback.copyFailed']);
    expect(FoxyTexts.english.feedback.dialogTitle, 'Feedback');
  });
  test(
    'menu and filter labels change without translating database overrides',
    () {
      final t = FoxyTexts.english;
      final menu = RouterMenu.itemTemplate;
      expect(menu.listTitle(t), 'Item template list');
      expect(menu.detailTitle(t), 'Item template details');
      expect(FeatureEntity(menu: menu).displayName(t), 'Item template');
      final custom = FeatureEntity(menu: menu, name: '设置', description: '物品模板');
      expect(custom.displayName(t), '设置');
      expect(custom.displayDescription(t), '物品模板');
      expect(
        FoxyTexts.chinese.resolve(FoxyMsg.filtersPageTextText),
        '文本（Text）',
      );
      expect(t.resolve(FoxyMsg.filtersPageTextText), 'Text');
    },
  );
  test('static option labels and refresh failures resolve at display time', () {
    final label = ItemEnums.itemStatTypeOptions[4]!;
    expect(FoxyTexts.english.resolve(label), 'Strength');
    expect(FoxyTexts.chinese.resolve(label), '力量');
    final failure = FoxyTexts.msg.errors.refreshFailed(
      FoxyExceptions.describe(const FormatException()),
    );
    expect(FoxyTexts.chinese.resolve(failure), startsWith('刷新列表失败'));
    expect(
      FoxyTexts.english.resolve(failure),
      startsWith('Could not refresh the list.'),
    );
  });
  test('a failure is not pinned to one language', () {
    final failure = FoxyExceptions.describe(const FormatException('bad input'));
    expect(failure, isA<FoxyMessage>());
    expect(FoxyTexts.chinese.resolve(failure), isNotEmpty);
    expect(FoxyTexts.english.resolve(failure), isNotEmpty);
    expect(
      FoxyTexts.english.resolve(failure),
      isNot(FoxyTexts.chinese.resolve(failure)),
    );
  });
  testWidgets('a community edition drives the framework locale', (
    tester,
  ) async {
    final packLocale = FoxyApp.localeOf('de-DE');
    expect(
      packLocale,
      const Locale.fromSubtags(languageCode: 'de', countryCode: 'DE'),
    );
    expect(
      FoxyApp.supportedLocales(packLocale).first,
      const Locale.fromSubtags(languageCode: 'de', countryCode: 'DE'),
    );
    late Locale resolved;
    late String drawerTooltip;
    await tester.pumpWidget(
      MaterialApp(
        locale: packLocale,
        supportedLocales: FoxyApp.supportedLocales(packLocale),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: Builder(
          builder: (context) {
            resolved = Localizations.localeOf(context);
            drawerTooltip = MaterialLocalizations.of(context)
                .openAppDrawerTooltip;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(
      resolved,
      const Locale.fromSubtags(languageCode: 'de', countryCode: 'DE'),
    );
    expect(drawerTooltip, 'Navigationsmenü öffnen');
  });
}
