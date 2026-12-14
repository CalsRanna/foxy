import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/item/view_model/glyph_property_detail_view_model.dart';
import 'package:foxy/feature/game_data/spell/picker/spell_entity_picker_delegates.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_ui/foxy_ui.dart';

class GlyphPropertyView extends StatelessWidget {
  final GlyphPropertyDetailViewModel viewModel;

  const GlyphPropertyView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    /// Basic
    final idInput = FoxyFormItem(
      label: '编号',
      child: FoxyNumberInput<int>(
        placeholder: 'ID',
        controller: viewModel.idController,
      ),
    );

    /// Property
    final spellIdInput = FoxyFormItem(
      label: '法术',
      child: FoxyEntityPicker(
        placeholder: 'SpellID',
        controller: viewModel.spellIdController,
        delegate: SpellEntityPickerDelegates.spell,
      ),
    );
    final glyphSlotFlagsInput = FoxyFormItem(
      label: '雕文类型',
      child: FoxyEnumPicker<int>(
        title: '雕文类型',
        controller: viewModel.glyphSlotFlagsController,
        options: GlyphPropertyConstants.glyphPropertySlotTypeOptions,
        placeholder: 'GlyphSlotFlags',
      ),
    );
    final spellIconIdInput = FoxyFormItem(
      label: '法术图标',
      child: FoxyEntityPicker(
        placeholder: 'SpellIconID',
        controller: viewModel.spellIconIdController,
        delegate: SpellEntityPickerDelegates.spellIcon,
      ),
    );

    /// Card rows
    final propertyRows = [
      Row(
        spacing: FoxyTheme.spacingSm,
        children: [
          Expanded(child: idInput),
          Expanded(child: spellIdInput),
          Expanded(child: glyphSlotFlagsInput),
          Expanded(child: spellIconIdInput),
        ],
      ),
    ];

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
          children: [FoxyFormSection(title: '基本信息', children: propertyRows)],
        ),
      ),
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
