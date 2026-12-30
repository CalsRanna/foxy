import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/shell/model/feedback_report.dart';
import 'package:foxy_i18n/foxy_i18n.dart';

void main() {
  const sampleDiagnostics = FeedbackDiagnostics(
    appVersion: '1.5.4+154',
    channel: 'stable',
    operatingSystem: 'windows (10.0.26100)',
    databaseVersion: '10.6.18-MariaDB',
    localeEnabled: true,
    dbcImportedCount: 28,
    dbcTotalCount: 28,
    errorLog: '[ERROR][2026-12-28 15:20:11] Failed to write <server_dir>/dbc',
    errorLogLineCount: 1,
  );

  group('FeedbackReport.extractSanitizedLogTail', () {
    test('returns empty result for blank input', () {
      final result = FeedbackReport.extractSanitizedLogTail('   \r\n\t  ');
      expect(result.text, isEmpty);
      expect(result.lineCount, 0);
    });

    test('redacts nested paths preferring the most specific placeholder', () {
      const raw =
          r'[ERROR] Open C:\Users\Alice\WoW\Data\zhCN\patch.mpq failed '
          r'from C:\Users\Alice\Desktop\foxy; password=supersecret api_key:sk-123';
      final result = FeedbackReport.extractSanitizedLogTail(
        raw,
        pathReplacements: {
          r'C:\Users\Alice': '<home>',
          r'C:\Users\Alice\WoW': '<client_dir>',
          r'C:\Users\Alice\Desktop\foxy': '<app_dir>',
        },
      );

      expect(result.text, contains(r'<client_dir>\Data\zhCN\patch.mpq'));
      expect(result.text, contains('<app_dir>'));
      expect(result.text, contains('password=<redacted>'));
      expect(result.text, contains('api_key:<redacted>'));
      expect(result.text, isNot(contains('Alice')));
      expect(result.text, isNot(contains('supersecret')));
      expect(result.text, isNot(contains('sk-123')));
    });

    test('keeps only the newest lines within line and character caps', () {
      final raw = List.generate(
        60,
        (index) => '[ERROR] line-${index + 1} ${'x' * 30}',
      ).join('\n');

      final result = FeedbackReport.extractSanitizedLogTail(
        raw,
        maxLines: 10,
        maxChars: 220,
      );

      expect(result.text.length, lessThanOrEqualTo(220));
      expect(result.text, contains('line-60'));
      expect(result.text, isNot(contains('line-1 ')));
      expect(result.lineCount, lessThanOrEqualTo(10));
      expect(result.lineCount, greaterThan(0));
    });
  });

  group('FeedbackReport formatting and GitHub URI', () {
    test('builds Markdown with heading, environment, and optional log', () {
      final report = FeedbackReport(
        kind: FeedbackKind.bug,
        serverOrigin: FeedbackServerOrigin.oneClick,
        title: '导出后游戏内未生效',
        description: '修改物品名称并导出 MPQ',
        diagnostics: sampleDiagnostics,
        includeErrorLog: true,
        texts: FoxyTexts.chinese,
      );

      expect(report.formattedTitle, '[Bug] 导出后游戏内未生效');
      final withLog = report.buildMarkdown(includeHeading: true);
      expect(withLog, contains('# [Bug] 导出后游戏内未生效'));
      expect(withLog, contains('### 反馈类型\n缺陷报告'));
      expect(withLog, contains('修改物品名称并导出 MPQ'));
      expect(withLog, contains('Foxy 版本：1.5.4+154（stable）'));
      expect(withLog, contains('服务端来源：AzerothCore 一键端'));
      expect(withLog, contains('数据库：10.6.18-MariaDB'));
      expect(withLog, contains('DBC 状态：已导入 28 / 28'));
      expect(withLog, contains('### 错误日志（data/error.log）'));

      final withoutLog = FeedbackReport(
        kind: FeedbackKind.feature,
        serverOrigin: FeedbackServerOrigin.docker,
        title: '[建议] 已带前缀标题',
        description: '   ',
        diagnostics: sampleDiagnostics,
        includeErrorLog: false,
        texts: FoxyTexts.chinese,
      );
      expect(withoutLog.formattedTitle, '[建议] 已带前缀标题');
      final body = withoutLog.buildMarkdown();
      expect(body, contains('### 详细描述\n（未填写）'));
      expect(body, isNot(contains('错误日志')));
    });

    test('builds prefilled GitHub URI and silently trims overlong logs', () {
      final longLog = List.generate(
        40,
        (index) => '[ERROR] batch-${index + 1} ${'abcdef0123456789' * 4}',
      ).join('\n');
      final report = FeedbackReport(
        kind: FeedbackKind.bug,
        serverOrigin: FeedbackServerOrigin.sourceBuild,
        title: '长日志测试',
        description: '复现步骤如下',
        diagnostics: FeedbackDiagnostics(
          appVersion: '1.5.4+154',
          channel: 'stable',
          operatingSystem: 'macos',
          databaseVersion: '8.0.36',
          localeEnabled: false,
          errorLog: longLog,
          errorLogLineCount: 40,
        ),
        includeErrorLog: true,
        texts: FoxyTexts.chinese,
      );

      final uri = report.buildGitHubIssueUri(urlLengthLimit: 2000);
      expect(uri.host, 'github.com');
      expect(uri.path, '/CalsRanna/foxy/issues/new');
      expect(uri.queryParameters['title'], '[Bug] 长日志测试');
      expect(uri.queryParameters['labels'], 'bug');
      expect(uri.toString().length, lessThanOrEqualTo(2000));
      expect(uri.queryParameters['body'], contains('Foxy 版本：1.5.4+154'));
    });
  });
}
