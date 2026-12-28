// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get feedbackDialogTitle => 'Feedback';

  @override
  String get feedbackCopyButton => 'Copy report';

  @override
  String get feedbackCancelButton => 'Cancel';

  @override
  String get feedbackSubmitButton => 'Submit on GitHub';

  @override
  String get feedbackTitleRequired => 'Enter a title first';

  @override
  String get feedbackKindLabel => 'Report type';

  @override
  String get feedbackServerOriginLabel => 'Server source';

  @override
  String get feedbackTitleLabel => 'Title';

  @override
  String get feedbackDescriptionLabel => 'Details';

  @override
  String get feedbackFillTemplateButton => 'Fill suggested format';

  @override
  String get feedbackEnvironmentSection => 'Environment';

  @override
  String get feedbackEnvironmentLoading => 'Collecting environment info…';

  @override
  String get feedbackEnvironmentHint =>
      'Collected automatically; no passwords, IPs or API keys';

  @override
  String get feedbackAppLabel => 'Foxy';

  @override
  String get feedbackSystemLabel => 'System';

  @override
  String get feedbackDatabaseLabel => 'Database';

  @override
  String get feedbackLocaleTablesLabel => 'Locale tables';

  @override
  String get feedbackDbcTablesLabel => 'DBC tables';

  @override
  String get feedbackErrorLogSection => 'Error log';

  @override
  String get feedbackErrorLogChecking =>
      'Checking the error log of this run (data/error.log)…';

  @override
  String feedbackErrorLogIncluded(int count) {
    return 'Include the error log of this run (data/error.log, $count lines, paths redacted)';
  }

  @override
  String get feedbackErrorLogEmpty =>
      'No warnings or errors in this run (data/error.log is empty)';

  @override
  String get feedbackUnknownVersion => 'Unknown version';

  @override
  String get feedbackUnknownSystem => 'Unknown system';

  @override
  String get feedbackCopiedToast => 'Report copied';

  @override
  String feedbackCopyFailed(String error) {
    return 'Failed to copy the report: $error';
  }

  @override
  String feedbackOpenFailed(String button) {
    return 'Could not open the GitHub issue page. Use \"$button\" to submit it manually.';
  }

  @override
  String feedbackOpenPageFailed(String error) {
    return 'Failed to open the issue page: $error';
  }
}
