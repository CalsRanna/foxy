/// Models and formatters for in-app feedback submission.
library;

import 'package:foxy_i18n/foxy_i18n.dart';

/// Environment snapshot and sanitized error-log excerpt attached to feedback.
final class FeedbackDiagnostics {
  final String? appVersion;
  final String channel;
  final String operatingSystem;
  final String? databaseVersion;
  final bool localeEnabled;
  final int? dbcImportedCount;
  final int? dbcTotalCount;
  final String errorLog;
  final int errorLogLineCount;

  const FeedbackDiagnostics({
    this.appVersion,
    required this.channel,
    required this.operatingSystem,
    this.databaseVersion,
    required this.localeEnabled,
    this.dbcImportedCount,
    this.dbcTotalCount,
    this.errorLog = '',
    this.errorLogLineCount = 0,
  });

  FoxyMessage get appVersionLabel => appVersion == null
      ? FoxyTexts.msg.feedback.report.unknownVersion
      : FoxyMessage.literal(appVersion!);

  FoxyMessage get databaseLabel => databaseVersion == null
      ? FoxyTexts.msg.feedback.report.disconnected
      : FoxyMessage.literal(databaseVersion!);

  bool get hasErrorLog => errorLog.trim().isNotEmpty;

  FoxyMessage get localeLabel => localeEnabled
      ? FoxyTexts.msg.feedback.report.enabled
      : FoxyTexts.msg.feedback.report.disabled;

  String dbcStatus(FoxyTexts texts) {
    final imported = dbcImportedCount;
    final total = dbcTotalCount;
    if (imported == null || total == null) {
      return texts.resolve(FoxyTexts.msg.feedback.report.notChecked);
    }
    return texts.feedback.report.imported(
      imported: '$imported',
      total: '$total',
    );
  }
}

/// Category of user feedback, mapped to a GitHub Issue label and prefix.
enum FeedbackKind {
  bug(
    label: FoxyMetadataAppMessages.feedbackReportBugLabel,
    githubLabel: 'bug',
    titlePrefix: FoxyMessage.literal('[Bug] '),
    titlePlaceholder: FoxyMetadataAppMessages.feedbackReportBugTitlePlaceholder,
    descriptionPlaceholder:
        FoxyMetadataAppMessages.feedbackReportBugDescriptionPlaceholder,
    template: FoxyMetadataAppMessages.feedbackReportBugTemplate,
  ),
  feature(
    label: FoxyMetadataAppMessages.feedbackReportFeatureLabel,
    githubLabel: 'enhancement',
    titlePrefix: FoxyMetadataAppMessages.feedbackReportFeatureTitlePrefix,
    titlePlaceholder:
        FoxyMetadataAppMessages.feedbackReportFeatureTitlePlaceholder,
    descriptionPlaceholder:
        FoxyMetadataAppMessages.feedbackReportFeatureDescriptionPlaceholder,
    template: FoxyMetadataAppMessages.feedbackReportFeatureTemplate,
  ),
  question(
    label: FoxyMetadataAppMessages.feedbackReportQuestionLabel,
    githubLabel: 'question',
    titlePrefix: FoxyMetadataAppMessages.feedbackReportQuestionTitlePrefix,
    titlePlaceholder:
        FoxyMetadataAppMessages.feedbackReportQuestionTitlePlaceholder,
    descriptionPlaceholder:
        FoxyMetadataAppMessages.feedbackReportQuestionDescriptionPlaceholder,
    template: FoxyMetadataAppMessages.feedbackReportQuestionTemplate,
  );

  final FoxyMessage label;
  final String githubLabel;
  final FoxyMessage titlePrefix;
  final FoxyMessage titlePlaceholder;
  final FoxyMessage descriptionPlaceholder;
  final FoxyMessage template;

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

  final FoxyTexts texts;
  const FeedbackReport({
    required this.texts,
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
    return '${texts.resolve(kind.titlePrefix)}$trimmed';
  }

  FoxyTexts get _texts => texts;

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
      texts: texts,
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
        texts: texts,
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
      _texts.feedback.report.typeOfFeedback(_texts.resolve(kind.label)),
      _texts.feedback.report.detailedDescription(
        desc.isEmpty ? _texts.feedback.report.empty : desc,
      ),
      _buildEnvironmentSection(),
    ];

    if (includeErrorLog && diagnostics.hasErrorLog) {
      final log = _trimTail(
        diagnostics.errorLog,
        maxChars: maxLogChars ?? defaultMaxLogChars,
      );
      if (log.isNotEmpty) {
        sections.add(_texts.feedback.report.errorLogMarkdown(log));
      }
    }
    return sections.join('\n\n');
  }

  String _buildEnvironmentSection() {
    return _texts.feedback.report.environmentSection(
      appVersion: _texts.resolve(diagnostics.appVersionLabel),
      channel: diagnostics.channel,
      operatingSystem: diagnostics.operatingSystem,
      reportText: _texts.resolve(serverOrigin.reportText),
      databaseLabel: _texts.resolve(diagnostics.databaseLabel),
      localeLabel: _texts.resolve(diagnostics.localeLabel),
      dbcStatusLabel: diagnostics.dbcStatus(_texts),
    );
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
  oneClick(
    label: FoxyMetadataAppMessages.feedbackReportOneClickLabel,
    reportText: FoxyMetadataAppMessages.feedbackReportOneClickReportText,
  ),
  sourceBuild(
    label: FoxyMetadataAppMessages.feedbackReportSourceBuildLabel,
    reportText: FoxyMetadataAppMessages.feedbackReportSourceBuildReportText,
  ),
  docker(
    label: FoxyMessage.literal('Docker'),
    reportText: FoxyMetadataAppMessages.feedbackReportDockerReportText,
  ),
  other(
    label: FoxyMetadataAppMessages.feedbackReportOtherLabel,
    reportText: FoxyMetadataAppMessages.feedbackReportOtherReportText,
  );

  final FoxyMessage label;
  final FoxyMessage reportText;

  const FeedbackServerOrigin({required this.label, required this.reportText});
}
