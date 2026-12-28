import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.g.dart';
import 'app_localizations_zh.g.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.g.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh'),
  ];

  /// No description provided for @feedbackDialogTitle.
  ///
  /// In zh, this message translates to:
  /// **'问题反馈'**
  String get feedbackDialogTitle;

  /// No description provided for @feedbackCopyButton.
  ///
  /// In zh, this message translates to:
  /// **'复制反馈内容'**
  String get feedbackCopyButton;

  /// No description provided for @feedbackCancelButton.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get feedbackCancelButton;

  /// No description provided for @feedbackSubmitButton.
  ///
  /// In zh, this message translates to:
  /// **'在 GitHub 提交'**
  String get feedbackSubmitButton;

  /// No description provided for @feedbackTitleRequired.
  ///
  /// In zh, this message translates to:
  /// **'请先填写问题标题'**
  String get feedbackTitleRequired;

  /// No description provided for @feedbackKindLabel.
  ///
  /// In zh, this message translates to:
  /// **'反馈类型'**
  String get feedbackKindLabel;

  /// No description provided for @feedbackServerOriginLabel.
  ///
  /// In zh, this message translates to:
  /// **'服务端来源'**
  String get feedbackServerOriginLabel;

  /// No description provided for @feedbackTitleLabel.
  ///
  /// In zh, this message translates to:
  /// **'问题标题'**
  String get feedbackTitleLabel;

  /// No description provided for @feedbackDescriptionLabel.
  ///
  /// In zh, this message translates to:
  /// **'详细描述'**
  String get feedbackDescriptionLabel;

  /// No description provided for @feedbackFillTemplateButton.
  ///
  /// In zh, this message translates to:
  /// **'填入建议格式'**
  String get feedbackFillTemplateButton;

  /// No description provided for @feedbackEnvironmentSection.
  ///
  /// In zh, this message translates to:
  /// **'环境信息'**
  String get feedbackEnvironmentSection;

  /// No description provided for @feedbackEnvironmentLoading.
  ///
  /// In zh, this message translates to:
  /// **'正在采集环境信息…'**
  String get feedbackEnvironmentLoading;

  /// No description provided for @feedbackEnvironmentHint.
  ///
  /// In zh, this message translates to:
  /// **'自动采集，不含密码、IP 与 API Key'**
  String get feedbackEnvironmentHint;

  /// No description provided for @feedbackAppLabel.
  ///
  /// In zh, this message translates to:
  /// **'Foxy'**
  String get feedbackAppLabel;

  /// No description provided for @feedbackSystemLabel.
  ///
  /// In zh, this message translates to:
  /// **'系统'**
  String get feedbackSystemLabel;

  /// No description provided for @feedbackDatabaseLabel.
  ///
  /// In zh, this message translates to:
  /// **'数据库'**
  String get feedbackDatabaseLabel;

  /// No description provided for @feedbackLocaleTablesLabel.
  ///
  /// In zh, this message translates to:
  /// **'本地化表'**
  String get feedbackLocaleTablesLabel;

  /// No description provided for @feedbackDbcTablesLabel.
  ///
  /// In zh, this message translates to:
  /// **'DBC 表'**
  String get feedbackDbcTablesLabel;

  /// No description provided for @feedbackErrorLogSection.
  ///
  /// In zh, this message translates to:
  /// **'错误日志'**
  String get feedbackErrorLogSection;

  /// No description provided for @feedbackErrorLogChecking.
  ///
  /// In zh, this message translates to:
  /// **'正在检查本次运行错误日志（data/error.log）…'**
  String get feedbackErrorLogChecking;

  /// No description provided for @feedbackErrorLogIncluded.
  ///
  /// In zh, this message translates to:
  /// **'附带本次运行错误日志（data/error.log，共 {count} 行，已脱敏路径）'**
  String feedbackErrorLogIncluded(int count);

  /// No description provided for @feedbackErrorLogEmpty.
  ///
  /// In zh, this message translates to:
  /// **'本次运行暂无警告或错误日志（data/error.log 为空）'**
  String get feedbackErrorLogEmpty;

  /// No description provided for @feedbackUnknownVersion.
  ///
  /// In zh, this message translates to:
  /// **'未知版本'**
  String get feedbackUnknownVersion;

  /// No description provided for @feedbackUnknownSystem.
  ///
  /// In zh, this message translates to:
  /// **'未知系统'**
  String get feedbackUnknownSystem;

  /// No description provided for @feedbackCopiedToast.
  ///
  /// In zh, this message translates to:
  /// **'已复制反馈内容'**
  String get feedbackCopiedToast;

  /// No description provided for @feedbackCopyFailed.
  ///
  /// In zh, this message translates to:
  /// **'复制反馈内容失败：{error}'**
  String feedbackCopyFailed(String error);

  /// No description provided for @feedbackOpenFailed.
  ///
  /// In zh, this message translates to:
  /// **'无法打开 GitHub 提交页面，可点击「{button}」手动提交'**
  String feedbackOpenFailed(String button);

  /// No description provided for @feedbackOpenPageFailed.
  ///
  /// In zh, this message translates to:
  /// **'打开反馈页面失败：{error}'**
  String feedbackOpenPageFailed(String error);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
