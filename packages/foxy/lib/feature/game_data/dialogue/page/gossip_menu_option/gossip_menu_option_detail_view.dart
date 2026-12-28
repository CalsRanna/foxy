import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/dialogue/page/gossip_menu_option/gossip_action_field.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/picker/dialogue_locale_picker_delegates.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/gossip_menu_option_detail_view_model.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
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
          children: [_buildBasicSection(context), _buildTextSection(context)],
        ),
      ),
    );
  }

  Widget _buildBasicSection(BuildContext context) {
    return FoxyFormSection(
      title: context.t.common.basicInfo,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.menuId,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.gossipMenu,
                controller: viewModel.menuIdController,
                placeholder: 'MenuID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.optionId,
              child: FoxyNumberInput<int>(
                controller: viewModel.optionIdController,
                placeholder: 'OptionID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.optionType,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gossipMenuOption.fields.optionType,
                controller: viewModel.optionTypeController,
                options: GossipMenuOptionConstants.gossipOptionTypes,
                placeholder: 'OptionType',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.optionIcon,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gossipMenuOption.fields.optionIcon,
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
              label: context.t.modules.gossipMenuOption.fields.optionNpcFlag,
              child: FoxyFlagPicker(
                controller: viewModel.optionNpcFlagController,
                flags: CreatureFlags.npcFlagOptions,
                title: context.t.modules.gossipMenuOption.fields.optionNpcFlag,
                placeholder: 'OptionNpcFlag',
              ),
            ),
            ValueListenableBuilder(
              valueListenable: viewModel.optionTypeController.controller,
              builder: (context, type, child) => GossipActionField.build(
                context,
                optionType: type ?? viewModel.optionTypeController.fallback,
                actionMenuIdController: viewModel.actionMenuIdController,
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.actionPoiId,
              child: FoxyEntityPicker(
                delegate: ReferenceEntityPickerDelegates.pointOfInterest,
                controller: viewModel.actionPoiIdController,
                placeholder: 'ActionPoiID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.boxCoded,
              child: FoxyEnumPicker<int>(
                title: context.t.modules.gossipMenuOption.fields.boxCoded,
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
              label: context.t.modules.gossipMenuOption.fields.boxMoney,
              child: FoxyNumberInput<int>(
                controller: viewModel.boxMoneyController,
                placeholder: 'BoxMoney',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.verifiedBuild,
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

  Widget _buildTextSection(BuildContext context) {
    return FoxyFormSection(
      title:
          context.t.modules.gossipMenuOption.titles.optionsAndConfirmationText,
      children: [
        FoxyFormRow.detail(
          children: [
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.optionText,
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
                    title: context.t.modules.gossipMenuOption.fields.optionText,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label: context
                  .t
                  .modules
                  .gossipMenuOption
                  .fields
                  .optionBroadcastTextId,
              child: FoxyEntityPicker(
                delegate: DialogueEntityPickerDelegates.broadcastText,
                controller: viewModel.optionBroadcastTextIdController,
                placeholder: 'OptionBroadcastTextID',
              ),
            ),
            FoxyFormItem(
              label: context.t.modules.gossipMenuOption.fields.boxText,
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
                    title: context.t.modules.gossipMenuOption.fields.boxText,
                  );
                },
              ),
            ),
            FoxyFormItem(
              label:
                  context.t.modules.gossipMenuOption.fields.boxBroadcastTextId,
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
