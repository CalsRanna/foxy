import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/catalog/feature_entity.dart';
import 'package:foxy/app/foxy_app.dart';
import 'package:foxy/app/router/router_menu.dart';
import 'package:foxy/shared/state/foxy_language_mode.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  test('feedback uses the active built-in language including placeholders', () {
    expect(FoxyTexts.chinese.feedback.dialogTitle, '问题反馈');
    expect(
      FoxyTexts.chinese.feedback.errorLogIncluded(4),
      '附带本次运行错误日志（data/error.log，共 4 行，已脱敏路径）',
    );
    expect(FoxyTexts.english.feedback.dialogTitle, 'Feedback');
    expect(
      FoxyTexts.english.feedback.errorLogIncluded(4),
      'Include the error log of this run (data/error.log, 4 lines, paths redacted)',
    );
    expect(
      FoxyTexts.english.feedback.copyFailed('user {input}'),
      'Failed to copy the report: user {input}',
    );
  });

  test(
    'FoxyLanguageMode parses config values and resolves system language',
    () {
      expect(FoxyLanguageMode.fromConfig('zh-CN'), FoxyLanguageMode.zh);
      expect(FoxyLanguageMode.fromConfig('en-US'), FoxyLanguageMode.en);
      expect(FoxyLanguageMode.fromConfig('system'), FoxyLanguageMode.system);
      expect(FoxyLanguageMode.fromConfig('unknown'), FoxyLanguageMode.system);
      expect(FoxyLanguageMode.fromConfig(null), FoxyLanguageMode.system);

      expect(FoxyLanguageMode.zh.resolve('en'), same(FoxyTexts.chinese));
      expect(FoxyLanguageMode.en.resolve('zh'), same(FoxyTexts.english));
      expect(FoxyLanguageMode.system.resolve('zh'), same(FoxyTexts.chinese));
      expect(FoxyLanguageMode.system.resolve('en'), same(FoxyTexts.english));
      expect(FoxyLanguageMode.system.resolve('ja'), same(FoxyTexts.english));
    },
  );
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
        FoxyTexts.chinese.resolve(FoxyConstMessages.filtersPageTextText),
        '文本（Text）',
      );
      expect(t.resolve(FoxyConstMessages.filtersPageTextText), 'Text');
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
  testWidgets('built-in language modes drive the framework locale', (
    tester,
  ) async {
    expect(FoxyApp.localeOf(FoxyLanguageMode.system), isNull);
    final zhLocale = FoxyApp.localeOf(FoxyLanguageMode.zh);
    final enLocale = FoxyApp.localeOf(FoxyLanguageMode.en);
    expect(zhLocale, const Locale('zh', 'CN'));
    expect(enLocale, const Locale('en', 'US'));
    late Locale resolved;
    late String drawerTooltip;
    await tester.pumpWidget(
      MaterialApp(
        locale: zhLocale,
        supportedLocales: FoxyApp.supportedLocales,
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
    expect(resolved.languageCode, 'zh');
    expect(drawerTooltip, '打开导航菜单');
  });
}
