import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_action_field.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy/shared/ui/picker/locale/foxy_locale_picker.dart';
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
      onSave: viewModel.persist,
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
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: '菜单 ID',
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.gossipMenu,
                controller: viewModel.menuIdController,
                placeholder: 'MenuID',
              ),
            ),
            FoxyFormItem(
              label: '选项 ID',
              child: FoxyNumberInput<int>(
                controller: viewModel.optionIdController,
                placeholder: 'OptionID',
              ),
            ),
            FoxyFormItem(
              label: '类型',
              child: FoxyEnumPicker<int>(
                title: '类型',
                controller: viewModel.optionTypeController,
                options: GossipMenuOptionConstants.gossipOptionTypes,
                placeholder: 'OptionType',
              ),
            ),
            FoxyFormItem(
              label: '图标',
              child: FoxyEnumPicker<int>(
                title: '图标',
                controller: viewModel.optionIconController,
                options: GossipMenuOptionConstants.gossipOptionIcons,
                placeholder: 'OptionIcon',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: '所需 NPC 标志',
              child: FoxyFlagPicker(
                controller: viewModel.optionNpcFlagController,
                flags: CreatureFlags.npcFlagOptions,
                title: '所需 NPC 标志',
                placeholder: 'OptionNpcFlag',
              ),
            ),
            ValueListenableBuilder(
              valueListenable: viewModel.optionTypeController.controller,
              builder: (context, type, child) => GossipActionField.build(
                optionType: type ?? viewModel.optionTypeController.fallback,
                actionMenuIdController: viewModel.actionMenuIdController,
              ),
            ),
            FoxyFormItem(
              label: '兴趣点',
              child: FoxyEntityPicker(
                delegate: ReferenceEntityPickerDelegates.pointOfInterest,
                controller: viewModel.actionPoiIdController,
                placeholder: 'ActionPoiID',
              ),
            ),
            FoxyFormItem(
              label: '需要输入文本',
              child: FoxyEnumPicker<int>(
                title: '需要输入文本',
                controller: viewModel.boxCodedController,
                options: GossipMenuOptionConstants.gossipBooleanOptions,
                placeholder: 'BoxCoded',
              ),
            ),
          ],
        ),
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: '所需铜币',
              child: FoxyNumberInput<int>(
                controller: viewModel.boxMoneyController,
                placeholder: 'BoxMoney',
              ),
            ),
            FoxyFormItem(
              label: '验证版本',
              child: FoxyNumberInput<int>(
                controller: viewModel.verifiedBuildController,
                placeholder: 'VerifiedBuild',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextSection() {
    return FoxyFormSection(
      title: '选项与确认文本',
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: '选项文本',
              fieldKey: 'OptionText',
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
            FoxyFormItem(
              label: '选项广播文本',
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: viewModel.optionBroadcastTextIdController,
                placeholder: 'OptionBroadcastTextID',
              ),
            ),
            FoxyFormItem(
              label: '确认文本',
              fieldKey: 'BoxText',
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
            FoxyFormItem(
              label: '确认广播文本',
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: viewModel.boxBroadcastTextIdController,
                placeholder: 'BoxBroadcastTextID',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
