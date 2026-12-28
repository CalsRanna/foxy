/// Models and formatters for in-app feedback submission.
library;

/// Environment snapshot and sanitized error-log excerpt attached to feedback.
final class FeedbackDiagnostics {
  final String appVersion;
  final String channel;
  final String operatingSystem;
  final String? databaseVersion;
  final bool localeEnabled;
  final int? dbcImportedCount;
  final int? dbcTotalCount;
  final String errorLog;
  final int errorLogLineCount;

  const FeedbackDiagnostics({
    required this.appVersion,
    required this.channel,
    required this.operatingSystem,
    this.databaseVersion,
    required this.localeEnabled,
    this.dbcImportedCount,
    this.dbcTotalCount,
    this.errorLog = '',
    this.errorLogLineCount = 0,
  });

  String get databaseLabel => databaseVersion ?? '未连接';

  String get dbcStatusLabel {
    final imported = dbcImportedCount;
    final total = dbcTotalCount;
    if (imported == null || total == null) return '未检测';
    return '已导入 $imported / $total';
  }

  bool get hasErrorLog => errorLog.trim().isNotEmpty;

  String get localeLabel => localeEnabled ? '已启用' : '未启用';
}

/// Category of user feedback, mapped to a GitHub Issue label and prefix.
enum FeedbackKind {
  bug(
    label: '缺陷报告',
    githubLabel: 'bug',
    titlePrefix: '[Bug] ',
    titlePlaceholder: '例：导出 MPQ 时提示文件被占用',
    descriptionPlaceholder: '请描述操作步骤、预期结果与实际现象；如涉及具体表或记录，可附带表名或 ID。',
    template:
        '### 复现步骤\n1. 打开 ...\n2. 修改 ...\n3. 点击 ...\n\n### 预期结果\n\n### 实际现象\n',
  ),
  feature(
    label: '功能建议',
    githubLabel: 'enhancement',
    titlePrefix: '[建议] ',
    titlePlaceholder: '例：希望能批量修改同一掉落组的掉落概率',
    descriptionPlaceholder: '请描述使用场景、当前痛点，以及希望 Foxy 如何支持。',
    template: '### 使用场景\n\n### 期望效果\n\n### 补充说明\n',
  ),
  question(
    label: '使用疑问',
    githubLabel: 'question',
    titlePrefix: '[咨询] ',
    titlePlaceholder: '例：一键端里同时有 patch-zhCN-Z.MPQ 时该怎么命名',
    descriptionPlaceholder: '请描述正在尝试完成的操作和卡住的地方。',
    template: '### 想实现的目标\n\n### 目前已尝试的步骤\n',
  );

  final String label;
  final String githubLabel;
  final String titlePrefix;
  final String titlePlaceholder;
  final String descriptionPlaceholder;
  final String template;

  const FeedbackKind({
    required this.label,
    required this.githubLabel,
    required this.titlePrefix,
    required this.titlePlaceholder,
    required this.descriptionPlaceholder,
    required this.template,
  });
}

/// Builds sanitized logs, Markdown bodies, and GitHub Issue URLs for feedback.
final class FeedbackReport {
  /// GitHub repository new-issue endpoint.
  static const githubNewIssueUrl =
      'https://github.com/CalsRanna/foxy/issues/new';

  /// Default tail limit for `data/error.log`.
  static const defaultMaxLogLines = 40;

  /// Default character cap for the tail excerpt of `data/error.log`.
  static const defaultMaxLogChars = 2000;

  /// Safe URL character ceiling so browsers and GitHub never reject with 414.
  static const maxGithubUrlLength = 6000;

  static final _secretPattern = RegExp(
    r'(password|passwd|api[_-]?key|token|secret)\s*([=:])\s*([^\s,;"]+)',
    caseSensitive: false,
  );

  final FeedbackKind kind;
  final FeedbackServerOrigin serverOrigin;
  final String title;
  final String description;
  final FeedbackDiagnostics diagnostics;
  final bool includeErrorLog;

  const FeedbackReport({
    required this.kind,
    required this.serverOrigin,
    required this.title,
    required this.description,
    required this.diagnostics,
    required this.includeErrorLog,
  });

  String get formattedTitle {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return '';
    if (trimmed.startsWith('[')) return trimmed;
    return '${kind.titlePrefix}$trimmed';
  }

  /// Builds a GitHub new-issue URL with title, label, and body prefilled.
  ///
  /// When the encoded URI would exceed [maxGithubUrlLength], silently shortens
  /// the attached error-log tail (keeping the newest lines) so the browser
  /// never fails with HTTP 414.
  Uri buildGitHubIssueUri({int urlLengthLimit = maxGithubUrlLength}) {
    final base = Uri.parse(githubNewIssueUrl);
    final issueTitle = formattedTitle;

    Uri encodeWith(String body) => base.replace(
      queryParameters: {
        if (issueTitle.isNotEmpty) 'title': issueTitle,
        'labels': kind.githubLabel,
        'body': body,
      },
    );

    final fullUri = encodeWith(buildMarkdown());
    if (fullUri.toString().length <= urlLengthLimit) return fullUri;

    if (includeErrorLog && diagnostics.hasErrorLog) {
      for (final cap in const [1200, 600, 300, 0]) {
        final candidate = encodeWith(buildMarkdown(maxLogChars: cap));
        if (candidate.toString().length <= urlLengthLimit) return candidate;
      }
    }

    // Extreme fallback: user wrote a very long description; keep environment
    // intact and trim description to fit URL limit.
    final withoutLog = FeedbackReport(
      kind: kind,
      serverOrigin: serverOrigin,
      title: title,
      description: description,
      diagnostics: diagnostics,
      includeErrorLog: false,
    );
    final raw = withoutLog.buildMarkdown();
    final candidate = encodeWith(raw);
    if (candidate.toString().length <= urlLengthLimit) return candidate;

    final shortenedDesc = description.trim().length > 600
        ? '${description.trim().substring(0, 600)}…'
        : description.trim();
    return encodeWith(
      FeedbackReport(
        kind: kind,
        serverOrigin: serverOrigin,
        title: title,
        description: shortenedDesc,
        diagnostics: diagnostics,
        includeErrorLog: false,
      ).buildMarkdown(),
    );
  }

  /// Builds the complete Markdown report for clipboard export or issue body.
  String buildMarkdown({bool includeHeading = false, int? maxLogChars}) {
    final desc = description.trim();
    final sections = <String>[
      if (includeHeading && formattedTitle.isNotEmpty) '# $formattedTitle',
      '### 反馈类型\n${kind.label}',
      '### 详细描述\n${desc.isEmpty ? '（未填写）' : desc}',
      _buildEnvironmentSection(),
    ];

    if (includeErrorLog && diagnostics.hasErrorLog) {
      final log = _trimTail(
        diagnostics.errorLog,
        maxChars: maxLogChars ?? defaultMaxLogChars,
      );
      if (log.isNotEmpty) {
        sections.add('### 错误日志（data/error.log）\n```text\n$log\n```');
      }
    }
    return sections.join('\n\n');
  }

  String _buildEnvironmentSection() {
    return '### 环境信息\n'
        '- Foxy 版本：${diagnostics.appVersion}（${diagnostics.channel}）\n'
        '- 操作系统：${diagnostics.operatingSystem}\n'
        '- 服务端来源：${serverOrigin.reportText}\n'
        '- 数据库：${diagnostics.databaseLabel}\n'
        '- 独立本地化表：${diagnostics.localeLabel}\n'
        '- DBC 状态：${diagnostics.dbcStatusLabel}';
  }

  /// Replaces local directory prefixes and common secret values, then extracts
  /// the newest tail bounded by [maxLines] and [maxChars].
  static ({String text, int lineCount}) extractSanitizedLogTail(
    String raw, {
    Map<String, String> pathReplacements = const {},
    int maxLines = defaultMaxLogLines,
    int maxChars = defaultMaxLogChars,
  }) {
    final normalized = raw.replaceAll('\r\n', '\n').trim();
    if (normalized.isEmpty) return (text: '', lineCount: 0);

    var sanitized = normalized;
    // Replace longest paths first so nested directories (e.g. client_dir
    // inside home) map to the more specific placeholder.
    final entries =
        pathReplacements.entries
            .where((entry) => entry.key.trim().isNotEmpty)
            .toList()
          ..sort((a, b) => b.key.length.compareTo(a.key.length));
    for (final entry in entries) {
      final path = entry.key.trim();
      final placeholder = entry.value;
      sanitized = _replacePathCaseInsensitive(sanitized, path, placeholder);
      final slashSwapped = path.contains('\\')
          ? path.replaceAll('\\', '/')
          : path.replaceAll('/', '\\');
      if (slashSwapped != path) {
        sanitized = _replacePathCaseInsensitive(
          sanitized,
          slashSwapped,
          placeholder,
        );
      }
    }

    sanitized = sanitized.replaceAllMapped(
      _secretPattern,
      (match) => '${match.group(1)}${match.group(2)}<redacted>',
    );

    final lines = sanitized
        .split('\n')
        .where((line) => line.trim().isNotEmpty)
        .toList();
    if (lines.isEmpty) return (text: '', lineCount: 0);

    final tailLines = lines.length > maxLines
        ? lines.sublist(lines.length - maxLines)
        : lines;
    final joined = tailLines.join('\n');
    final bounded = _trimTail(joined, maxChars: maxChars);
    final actualLines = bounded.isEmpty ? 0 : bounded.split('\n').length;
    return (text: bounded, lineCount: actualLines);
  }

  static String _replacePathCaseInsensitive(
    String input,
    String target,
    String replacement,
  ) {
    final pattern = RegExp(RegExp.escape(target), caseSensitive: false);
    return input.replaceAll(pattern, replacement);
  }

  static String _trimTail(String text, {required int maxChars}) {
    if (maxChars <= 0) return '';
    if (text.length <= maxChars) return text;
    final start = text.length - maxChars;
    final nextNewline = text.indexOf('\n', start);
    if (nextNewline != -1 && nextNewline + 1 < text.length) {
      return text.substring(nextNewline + 1);
    }
    return text.substring(start);
  }
}

/// How the user's AzerothCore server was obtained or deployed.
enum FeedbackServerOrigin {
  oneClick(label: '一键端', reportText: 'AzerothCore 一键端'),
  sourceBuild(label: '自行编译', reportText: '官方源码自行编译（AzerothCore）'),
  docker(label: 'Docker', reportText: 'Docker 本地环境'),
  other(label: '其他', reportText: '其他 / 不确定');

  final String label;
  final String reportText;

  const FeedbackServerOrigin({required this.label, required this.reportText});
}
