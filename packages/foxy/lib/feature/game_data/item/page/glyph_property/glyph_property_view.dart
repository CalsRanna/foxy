import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/view_model/glyph_property_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class GlyphPropertyView extends StatelessWidget {
  final GlyphPropertyDetailViewModel viewModel;

  const GlyphPropertyView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final idInput = FoxyFormItem(
      label: context.t.modules.glyphProperty.fields.id,
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );

    /// Property
    final spellIdInput = FoxyFormItem(
      label: context.t.modules.glyphProperty.fields.spellID,
      child: FoxyEntityPicker(
        placeholder: 'SpellID',
        controller: viewModel.spellIdController,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final glyphSlotFlagsInput = FoxyFormItem(
      label: context.t.modules.glyphProperty.fields.glyphSlotFlags,
      child: FoxyEnumPicker<int>(
        title: context.t.modules.glyphProperty.fields.glyphSlotFlags,
        controller: viewModel.glyphSlotFlagsController,
        options: GlyphPropertyConstants.glyphPropertySlotTypeOptions,
        placeholder: 'GlyphSlotFlags',
      ),
    );
    final spellIconIdInput = FoxyFormItem(
      label: context.t.modules.glyphProperty.fields.spellIconID,
      child: FoxyEntityPicker(
        placeholder: 'SpellIconID',
        controller: viewModel.spellIconIdController,
        delegate: SpellEntityPickerDelegates.spellIcon,
      ),
    );

    /// Card rows
    final propertyRows = [
      FoxyFormRow.detail(
        children: [
          idInput,
          spellIdInput,
          glyphSlotFlagsInput,
          spellIconIdInput,
        ],
      ),
    ];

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
              children: propertyRows,
            ),
          ],
        ),
      ),
    );
  }
}
