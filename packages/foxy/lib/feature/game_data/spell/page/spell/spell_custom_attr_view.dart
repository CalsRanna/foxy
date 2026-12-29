import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/spell/view_model/spell_custom_attr_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_flag_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

class SpellCustomAttrView extends StatefulWidget {
  final int spellId;

  const SpellCustomAttrView({super.key, required this.spellId});

  @override
  State<SpellCustomAttrView> createState() => _SpellCustomAttrViewState();
}

class _SpellCustomAttrViewState extends State<SpellCustomAttrView> {
  final viewModel = GetIt.instance.get<SpellCustomAttrLinkedDetailViewModel>();

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: viewModel.persist,
      child: SignalBuilder(
        builder: (context) {
          viewModel.entity.value;

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: FoxyTheme.spacingLg,
              children: [
                FoxyFormSection(
                  title: context.t.modules.spell.titles.customAttributes,
                  children: [
                    FoxyFormRow.detail(
                      children: [
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.spellId,
                          child: FoxyNumberInput<int>(
                            controller: viewModel.spellIdController,
                            placeholder: 'spell_id',
                          ),
                        ),
                        FoxyFormItem(
                          label: context.t.modules.spell.fields.attributes,
                          child: FoxyFlagPicker(
                            controller: viewModel.attributesController,
                            flags: SpellFlags.spellCustomAttributeOptions,
                            title:
                                context.t.modules.spell.titles.customAttributes,
                            placeholder: 'attributes',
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
  void didUpdateWidget(covariant SpellCustomAttrView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spellId != widget.spellId) {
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
      await viewModel.initSignals(linkKey: widget.spellId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.loadFailed(FoxyExceptions.describe(error)),
      );
    }
  }
}
