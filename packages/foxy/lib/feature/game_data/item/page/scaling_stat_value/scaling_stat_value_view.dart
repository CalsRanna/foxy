import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/view_model/scaling_stat_value_detail_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_ui/foxy_ui.dart';

class ScalingStatValueView extends StatelessWidget {
  final ScalingStatValueDetailViewModel viewModel;

  const ScalingStatValueView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    // Group 1: basic info
    final idInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );
    final charlevelInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.charlevel,
      child: FoxyNumberInput<int>(
        placeholder: 'Charlevel',
        controller: viewModel.charlevelController,
      ),
    );

    // Group 2: budget values
    final shoulderBudgetInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.shoulderBudget,
      child: FoxyNumberInput<int>(
        placeholder: 'ShoulderBudget',
        controller: viewModel.shoulderBudgetController,
      ),
    );
    final trinketBudgetInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.trinketBudget,
      child: FoxyNumberInput<int>(
        placeholder: 'TrinketBudget',
        controller: viewModel.trinketBudgetController,
      ),
    );
    final weaponBudget1HInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.weaponBudget1H,
      child: FoxyNumberInput<int>(
        placeholder: 'WeaponBudget1H',
        controller: viewModel.weaponBudget1HController,
      ),
    );
    final rangedBudgetInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.rangedBudget,
      child: FoxyNumberInput<int>(
        placeholder: 'RangedBudget',
        controller: viewModel.rangedBudgetController,
      ),
    );
    final primaryBudgetInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.primaryBudget,
      child: FoxyNumberInput<int>(
        placeholder: 'PrimaryBudget',
        controller: viewModel.primaryBudgetController,
      ),
    );
    final tertiaryBudgetInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.tertiaryBudget,
      child: FoxyNumberInput<int>(
        placeholder: 'TertiaryBudget',
        controller: viewModel.tertiaryBudgetController,
      ),
    );
    final spellPowerInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.spellPower,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellPower',
        controller: viewModel.spellPowerController,
      ),
    );

    // Group 3: armor values
    final clothShoulderArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.clothShoulderArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'ClothShoulderArmor',
        controller: viewModel.clothShoulderArmorController,
      ),
    );
    final leatherShoulderArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.leatherShoulderArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'LeatherShoulderArmor',
        controller: viewModel.leatherShoulderArmorController,
      ),
    );
    final mailShoulderArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.mailShoulderArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'MailShoulderArmor',
        controller: viewModel.mailShoulderArmorController,
      ),
    );
    final plateShoulderArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.plateShoulderArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'PlateShoulderArmor',
        controller: viewModel.plateShoulderArmorController,
      ),
    );
    final clothCloakArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.clothCloakArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'ClothCloakArmor',
        controller: viewModel.clothCloakArmorController,
      ),
    );
    final clothChestArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.clothChestArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'ClothChestArmor',
        controller: viewModel.clothChestArmorController,
      ),
    );
    final leatherChestArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.leatherChestArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'LeatherChestArmor',
        controller: viewModel.leatherChestArmorController,
      ),
    );
    final mailChestArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.mailChestArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'MailChestArmor',
        controller: viewModel.mailChestArmorController,
      ),
    );
    final plateChestArmorInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.plateChestArmor,
      child: FoxyNumberInput<int>(
        placeholder: 'PlateChestArmor',
        controller: viewModel.plateChestArmorController,
      ),
    );

    // Group 4: DPS values
    final weaponDPS1HInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.weaponDPS1H,
      child: FoxyNumberInput<int>(
        placeholder: 'WeaponDPS1H',
        controller: viewModel.weaponDPS1HController,
      ),
    );
    final weaponDPS2HInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.weaponDPS2H,
      child: FoxyNumberInput<int>(
        placeholder: 'WeaponDPS2H',
        controller: viewModel.weaponDPS2HController,
      ),
    );
    final spellcasterDPS1HInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.spellcasterDPS1H,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellcasterDPS1H',
        controller: viewModel.spellcasterDPS1HController,
      ),
    );
    final spellcasterDPS2HInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.spellcasterDPS2H,
      child: FoxyNumberInput<int>(
        placeholder: 'SpellcasterDPS2H',
        controller: viewModel.spellcasterDPS2HController,
      ),
    );
    final rangedDPSInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.rangedDPS,
      child: FoxyNumberInput<int>(
        placeholder: 'RangedDPS',
        controller: viewModel.rangedDPSController,
      ),
    );
    final wandDPSInput = FoxyFormItem(
      label: context.t.modules.scalingStatValue.fields.wandDPS,
      child: FoxyNumberInput<int>(
        placeholder: 'WandDPS',
        controller: viewModel.wandDPSController,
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
                FoxyFormRow.detail(children: [idInput, charlevelInput]),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.scalingStatValue.titles.budgetValue,
              children: [
                FoxyFormRow.detail(
                  children: [
                    shoulderBudgetInput,
                    trinketBudgetInput,
                    weaponBudget1HInput,
                    rangedBudgetInput,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    primaryBudgetInput,
                    tertiaryBudgetInput,
                    spellPowerInput,
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.scalingStatValue.titles.armorValue,
              children: [
                FoxyFormRow.detail(
                  children: [
                    clothShoulderArmorInput,
                    leatherShoulderArmorInput,
                    mailShoulderArmorInput,
                    plateShoulderArmorInput,
                  ],
                ),
                FoxyFormRow.detail(
                  children: [
                    clothChestArmorInput,
                    leatherChestArmorInput,
                    mailChestArmorInput,
                    plateChestArmorInput,
                  ],
                ),
                FoxyFormRow.detail(children: [clothCloakArmorInput]),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.scalingStatValue.titles.dpsValue,
              children: [
                FoxyFormRow.detail(
                  children: [
                    weaponDPS1HInput,
                    weaponDPS2HInput,
                    spellcasterDPS1HInput,
                    spellcasterDPS2HInput,
                  ],
                ),
                FoxyFormRow.detail(children: [rangedDPSInput, wandDPSInput]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
