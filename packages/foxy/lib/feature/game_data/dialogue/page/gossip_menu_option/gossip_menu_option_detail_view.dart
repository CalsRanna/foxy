import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Main form view for standalone `gossip_menu_option` detail page.
class GossipMenuOptionDetailView extends StatelessWidget {
  final GossipMenuOptionDetailViewModel viewModel;

  const GossipMenuOptionDetailView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: () => _persist(context),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: FoxyTheme.spacingLg,
          children: [_buildBasicSection(), _buildTextSection()],
        ),
      ),
    );
  }

  Widget _buildBasicSection() {
    return FoxyFormSection(
      title: '基本信息',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '菜单 ID',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.gossipMenu,
                  controller: viewModel.menuIdController,
                  placeholder: 'MenuID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '选项 ID',
                child: FoxyNumberInput<int>(
                  controller: viewModel.optionIdController,
                  placeholder: 'OptionID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '类型',
                child: FoxyEnumPicker<int>(
                  title: '类型',
                  controller: viewModel.optionTypeController,
                  options: GossipMenuOptionConstants.gossipOptionTypes,
                  placeholder: 'OptionType',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '图标',
                child: FoxyEnumPicker<int>(
                  title: '图标',
                  controller: viewModel.optionIconController,
                  options: GossipMenuOptionConstants.gossipOptionIcons,
                  placeholder: 'OptionIcon',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '所需 NPC 标志',
                child: FoxyFlagPicker(
                  controller: viewModel.optionNpcFlagController,
                  flags: CreatureFlags.npcFlagOptions,
                  title: '所需 NPC 标志',
                  placeholder: 'OptionNpcFlag',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '目标菜单 ID',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.gossipMenu,
                  controller: viewModel.actionMenuIdController,
                  placeholder: 'ActionMenuID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '兴趣点',
                child: FoxyEntityPicker(
                  delegate: ReferenceEntityPickerDelegates.pointOfInterest,
                  controller: viewModel.actionPoiIdController,
                  placeholder: 'ActionPoiID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '需要输入文本',
                child: FoxyEnumPicker<int>(
                  title: '需要输入文本',
                  controller: viewModel.boxCodedController,
                  options: GossipMenuOptionConstants.gossipBooleanOptions,
                  placeholder: 'BoxCoded',
                ),
              ),
            ),
          ],
        ),
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '所需铜币',
                child: FoxyNumberInput<int>(
                  controller: viewModel.boxMoneyController,
                  placeholder: 'BoxMoney',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '验证版本',
                child: FoxyNumberInput<int>(
                  controller: viewModel.verifiedBuildController,
                  placeholder: 'VerifiedBuild',
                ),
              ),
            ),
            const Expanded(child: SizedBox()),
            const Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }

  Widget _buildTextSection() {
    return FoxyFormSection(
      title: '选项与确认文本',
      children: [
        Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            Expanded(
              child: FoxyFormItem(
                label: '选项文本',
                child: SignalBuilder(
                  builder: (_) {
                    final key = viewModel.persistedKey.value;
                    return FoxyLocalePicker(
                      entry: key?.menuId,
                      ownerKey: key,
                      controller: viewModel.optionTextController,
                      delegate: DialogueLocalePickerDelegates
                          .gossipMenuOptionOptionText,
                      placeholder: 'OptionText',
                      title: '选项文本',
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '选项广播文本',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.broadcastText,
                  controller: viewModel.optionBroadcastTextIdController,
                  placeholder: 'OptionBroadcastTextID',
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '确认文本',
                child: SignalBuilder(
                  builder: (_) {
                    final key = viewModel.persistedKey.value;
                    return FoxyLocalePicker(
                      entry: key?.menuId,
                      ownerKey: key,
                      controller: viewModel.boxTextController,
                      delegate:
                          DialogueLocalePickerDelegates.gossipMenuOptionBoxText,
                      placeholder: 'BoxText',
                      title: '确认文本',
                    );
                  },
                ),
              ),
            ),
            Expanded(
              child: FoxyFormItem(
                label: '确认广播文本',
                child: FoxyEntityPicker(
                  delegate: DialogueEntityPickerDelegates.broadcastText,
                  controller: viewModel.boxBroadcastTextIdController,
                  placeholder: 'BoxBroadcastTextID',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _persist(BuildContext context) async {
    try {
      await viewModel.persist();
      if (!context.mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!context.mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
