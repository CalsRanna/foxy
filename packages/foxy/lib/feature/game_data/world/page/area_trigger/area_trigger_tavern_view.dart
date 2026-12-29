import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_tavern_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_enum_picker.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class AreaTriggerTavernView extends StatefulWidget {
  final int triggerId;

  const AreaTriggerTavernView({super.key, required this.triggerId});

  @override
  State<AreaTriggerTavernView> createState() => _AreaTriggerTavernViewState();
}

class _AreaTriggerTavernViewState extends State<AreaTriggerTavernView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<AreaTriggerTavernLinkedDetailViewModel>();

  @override
  ReadonlySignal<FoxyMessage?> get dialogError => viewModel.refreshError;

  @override
  FoxyMessage? get dialogFailure => viewModel.lastRefreshFailure;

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
          children: [
            FoxyFormSection(
              title: context.t.common.basicInfo,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label: context.t.modules.areaTrigger.fields.id,
                      child: FoxyNumberInput<int>(
                        controller: viewModel.idController,
                        placeholder: 'id',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.areaTrigger.fields.name,
                      child: FoxyStringInput(
                        controller: viewModel.nameController,
                        placeholder: 'name',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.areaTrigger.fields.faction,
                      child: FoxyEnumPicker<int>(
                        title: context.t.modules.areaTrigger.fields.faction,
                        options: AreaTableConstants.areaTeamOptions,
                        controller: viewModel.factionController,
                        placeholder: 'faction',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant AreaTriggerTavernView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.triggerId != widget.triggerId && widget.triggerId > 0) {
      viewModel.setLinkKey(widget.triggerId);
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
    if (widget.triggerId > 0) {
      viewModel.initSignals(linkKey: widget.triggerId);
    }
  }
}
