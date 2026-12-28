import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_group_stack_rule_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:signals/signals_flutter.dart';

class SpellGroupStackRuleView extends StatelessWidget {
  final SpellGroupStackRuleDetailViewModel viewModel;

  const SpellGroupStackRuleView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final groupIdInput = FoxyFormItem(
      label: context.t.modules.spellGroup.fields.groupid,
      child: FoxyNumberInput<int>(
        placeholder: 'group_id',
        controller: viewModel.groupIdController,
      ),
    );
    final stackRuleInput = FoxyFormItem(
      label: context.t.modules.spellGroup.fields.stackRule,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.spellGroup.fields.stackRule,
        controller: viewModel.stackRuleController,
        options: SpellEnums.spellGroupStackRuleOptions,
        placeholder: 'stack_rule',
      ),
    );
    final descriptionInput = FoxyFormItem(
      label: context.t.modules.spellGroup.fields.description,
      child: FoxyStringInput(
        placeholder: 'description',
        controller: viewModel.descriptionController,
      ),
    );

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
          children: [
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [groupIdInput, stackRuleInput, descriptionInput],
                ),
                SignalBuilder(
                  builder: (context) {
                    if (viewModel.hasStackRule.value ||
                        viewModel.persistedKey.value == null) {
                      return const SizedBox.shrink();
                    }
                    return Text(
                      context
                          .t
                          .modules
                          .spellGroup
                          .theActSTechnicalTeamCurrently,
                      style: TextStyle(
                        fontSize: FoxyTheme.fontSizeSmall,
                        color: FoxyTheme.colorsOf(context).mutedForeground,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
