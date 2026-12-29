import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/reference/picker/reference_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/world/view_model/area_trigger_teleport_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

class AreaTriggerTeleportView extends StatefulWidget {
  final int triggerId;

  const AreaTriggerTeleportView({super.key, required this.triggerId});

  @override
  State<AreaTriggerTeleportView> createState() =>
      _AreaTriggerTeleportViewState();
}

class _AreaTriggerTeleportViewState extends State<AreaTriggerTeleportView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<AreaTriggerTeleportLinkedDetailViewModel>();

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
                        placeholder: 'ID',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.areaTrigger.fields.name,
                      child: FoxyStringInput(
                        controller: viewModel.nameController,
                        placeholder: 'Name',
                      ),
                    ),
                    FoxyFormItem(
                      label: context.t.modules.areaTrigger.fields.targetMap,
                      child: FoxyEntityPicker(
                        delegate: ReferenceEntityPickerDelegates.map,
                        controller: viewModel.targetMapController,
                        placeholder: 'target_map',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            FoxyFormSection(
              title: context.t.modules.areaTrigger.titles.targetCoordinates,
              children: [
                FoxyFormRow.detail(
                  children: [
                    FoxyFormItem(
                      label:
                          context.t.modules.areaTrigger.fields.targetPositionX,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.targetPositionXController,
                        placeholder: 'target_position_x',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.areaTrigger.fields.targetPositionY,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.targetPositionYController,
                        placeholder: 'target_position_y',
                      ),
                    ),
                    FoxyFormItem(
                      label:
                          context.t.modules.areaTrigger.fields.targetPositionZ,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.targetPositionZController,
                        placeholder: 'target_position_z',
                      ),
                    ),
                    FoxyFormItem(
                      label: context
                          .t
                          .modules
                          .areaTrigger
                          .fields
                          .targetOrientation,
                      child: FoxyNumberInput<double>(
                        controller: viewModel.targetOrientationController,
                        placeholder: 'target_orientation',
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
  void didUpdateWidget(covariant AreaTriggerTeleportView oldWidget) {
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
