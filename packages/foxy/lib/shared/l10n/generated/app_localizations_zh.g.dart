// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get feedbackDialogTitle => '问题反馈';

  @override
  String get feedbackCopyButton => '复制反馈内容';

  @override
  String get feedbackCancelButton => '取消';

  @override
  String get feedbackSubmitButton => '在 GitHub 提交';

  @override
  String get feedbackTitleRequired => '请先填写问题标题';

  @override
  String get feedbackKindLabel => '反馈类型';

  @override
  String get feedbackServerOriginLabel => '服务端来源';

  @override
  String get feedbackTitleLabel => '问题标题';

  @override
  String get feedbackDescriptionLabel => '详细描述';

  @override
  String get feedbackFillTemplateButton => '填入建议格式';

  @override
  String get feedbackEnvironmentSection => '环境信息';

  @override
  String get feedbackEnvironmentLoading => '正在采集环境信息…';

  @override
  String get feedbackEnvironmentHint => '自动采集，不含密码、IP 与 API Key';

  @override
  String get feedbackAppLabel => 'Foxy';

  @override
  String get feedbackSystemLabel => '系统';

  @override
  String get feedbackDatabaseLabel => '数据库';

  @override
  String get feedbackLocaleTablesLabel => '本地化表';

  @override
  String get feedbackDbcTablesLabel => 'DBC 表';

  @override
  String get feedbackErrorLogSection => '错误日志';

  @override
  String get feedbackErrorLogChecking => '正在检查本次运行错误日志（data/error.log）…';

  @override
  String feedbackErrorLogIncluded(int count) {
    return '附带本次运行错误日志（data/error.log，共 $count 行，已脱敏路径）';
  }

  @override
  String get feedbackErrorLogEmpty => '本次运行暂无警告或错误日志（data/error.log 为空）';

  @override
  String get feedbackUnknownVersion => '未知版本';

  @override
  String get feedbackUnknownSystem => '未知系统';

  @override
  String get feedbackCopiedToast => '已复制反馈内容';

  @override
  String feedbackCopyFailed(String error) {
    return '复制反馈内容失败：$error';
  }

  @override
  String feedbackOpenFailed(String button) {
    return '无法打开 GitHub 提交页面，可点击「$button」手动提交';
  }

  @override
  String feedbackOpenPageFailed(String error) {
    return '打开反馈页面失败：$error';
  }
}
