import 'package:flutter/material.dart';
import 'package:foxy/exception/foxy_exceptions.dart';
import 'package:foxy/view_model/achievement_reward_linked_detail_view_model.dart';
import 'package:foxy/widget/dialog/dialog_util.dart';
import 'package:foxy/widget/form/foxy_detail_form_scope.dart';
import 'package:foxy/widget/form/foxy_number_input.dart';
import 'package:foxy/widget/picker/delegate/foxy_entity_picker_delegates.dart';
import 'package:foxy/widget/picker/delegate/foxy_locale_picker_delegates.dart';
import 'package:foxy/widget/picker/foxy_entity_picker.dart';
import 'package:foxy/widget/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_widget/foxy_widget.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Achievement reward sub-tab (`achievement_reward` + `achievement_reward_locale`).
class AchievementRewardView extends StatefulWidget {
  final int achievementId;

  const AchievementRewardView({super.key, required this.achievementId});

  @override
  State<AchievementRewardView> createState() => _AchievementRewardViewState();
}

class _AchievementRewardViewState extends State<AchievementRewardView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<AchievementRewardLinkedDetailViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      child: SignalBuilder(
        builder: (_) {
          viewModel.entity.value;
          final entry = viewModel.editingKey.value;
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxySpacing.md,
              children: [
                FoxyFormSection(
                  title: '称号与物品奖励',
                  children: [
                    Row(
                      spacing: FoxySpacing.sm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: '成就编号',
                            child: FoxyNumberInput<int>(
                              controller: viewModel.idController,
                              placeholder: 'ID',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '联盟称号',
                            child: FoxyEntityPicker(
                              delegate: FoxyEntityPickerDelegates.charTitle,
                              controller: viewModel.titleAController,
                              placeholder: 'TitleA',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '部落称号',
                            child: FoxyEntityPicker(
                              delegate: FoxyEntityPickerDelegates.charTitle,
                              controller: viewModel.titleHController,
                              placeholder: 'TitleH',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '奖励物品',
                            child: FoxyEntityPicker(
                              delegate: FoxyEntityPickerDelegates.itemTemplate,
                              controller: viewModel.itemIdController,
                              placeholder: 'ItemID',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                FoxyFormSection(
                  title: '奖励邮件',
                  children: [
                    Row(
                      spacing: FoxySpacing.sm,
                      children: [
                        Expanded(
                          child: FoxyFormItem(
                            label: '发件生物',
                            child: FoxyEntityPicker(
                              delegate:
                                  FoxyEntityPickerDelegates.creatureTemplate,
                              controller: viewModel.senderController,
                              placeholder: 'Sender',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '邮件模板',
                            child: FoxyEntityPicker(
                              delegate: FoxyEntityPickerDelegates.mailTemplate,
                              controller: viewModel.mailTemplateIdController,
                              placeholder: 'MailTemplateID',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '邮件主题',
                            child: FoxyLocalePicker(
                              entry: entry,
                              controller: viewModel.subjectController,
                              delegate: FoxyLocalePickerDelegates
                                  .achievementRewardSubject,
                              placeholder: 'Subject',
                              title: '邮件主题',
                            ),
                          ),
                        ),
                        Expanded(
                          child: FoxyFormItem(
                            label: '邮件正文',
                            child: FoxyLocalePicker(
                              entry: entry,
                              controller: viewModel.bodyController,
                              delegate: FoxyLocalePickerDelegates
                                  .achievementRewardBody,
                              placeholder: 'Body',
                              title: '邮件正文',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void didUpdateWidget(covariant AchievementRewardView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.achievementId != widget.achievementId) {
      _initialize();
    }
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(linkKey: widget.achievementId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _persist() async {
    try {
      await viewModel.persist();
      if (!mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
