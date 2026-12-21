import 'package:flutter/material.dart';
import 'package:foxy/feature/game_data/creature/picker/creature_entity_picker_delegates.dart';
import 'package:foxy/feature/game_data/creature/view_model/creature_default_trainer_linked_detail_view_model.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_detail_form_scope.dart';
import 'package:foxy/shared/ui/form/foxy_number_input.dart';
import 'package:foxy/shared/ui/picker/foxy_entity_picker.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:signals/signals_flutter.dart';

/// Default trainer binding tab (`creature_default_trainer`).
class CreatureDefaultTrainerView extends StatefulWidget {
  final int creatureId;

  const CreatureDefaultTrainerView({super.key, required this.creatureId});

  @override
  State<CreatureDefaultTrainerView> createState() =>
      _CreatureDefaultTrainerViewState();
}

class _CreatureDefaultTrainerViewState extends State<CreatureDefaultTrainerView>
    with DialogErrorState {
  final viewModel = GetIt.instance
      .get<CreatureDefaultTrainerLinkedDetailViewModel>();

  @override
  ReadonlySignal<String?> get dialogError => viewModel.refreshError;

  @override
  Widget build(BuildContext context) {
    return FoxyDetailFormScope(
      viewModel: viewModel,
      loading: viewModel.loading,
      submitting: viewModel.submitting,
      errorMessage: viewModel.errorMessage,
      onSave: _persist,
      extraActions: [
        SignalBuilder(
          builder: (_) {
            if (viewModel.editingKey.value == null) {
              return const SizedBox.shrink();
            }
            // Unbinding a trainer removes only the association, not the trainer.
            // ignore: foxy_lint/no_linked_detail_delete_action
            return ShadButton.destructive(
              enabled: !viewModel.loading.value && !viewModel.submitting.value,
              onPressed: _destroy,
              child: const Text('解除绑定'),
            );
          },
        ),
      ],
      child: SignalBuilder(
        builder: (_) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: FoxyTheme.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: FoxyTheme.spacingLg,
            children: [
              FoxyFormSection(
                title: '默认训练师绑定',
                children: [
                  Row(
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Expanded(
                        child: FoxyFormItem(
                          label: '生物编号',
                          child: FoxyNumberInput<int>(
                            controller: viewModel.creatureIdController,
                            placeholder: 'CreatureId',
                          ),
                        ),
                      ),
                      Expanded(
                        child: FoxyFormItem(
                          label: '训练师',
                          child: FoxyEntityPicker(
                            delegate: CreatureEntityPickerDelegates.trainer,
                            controller: viewModel.trainerIdController,
                            placeholder: 'TrainerId',
                          ),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant CreatureDefaultTrainerView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.creatureId != widget.creatureId) {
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

  Future<void> _destroy() async {
    final confirmed = await DialogUtil.instance.confirm(
      title: '确认解除绑定',
      description: '确定要解除该生物的默认训练师绑定吗？不会删除训练师模板本身。',
      confirmText: '解除绑定',
      destructive: true,
    );
    if (!confirmed) return;
    try {
      // This is the confirmed default trainer unbind action.
      // ignore: foxy_lint/no_linked_detail_delete_action
      await viewModel.destroy();
      if (!mounted) return;
      DialogUtil.instance.success('已解除训练师绑定');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('解除绑定失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _initialize() async {
    try {
      await viewModel.initSignals(linkKey: widget.creatureId);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('加载失败：${FoxyExceptions.message(error)}');
    }
  }

  Future<void> _persist() async {
    try {
      await viewModel.persist();
      if (!mounted) return;
      DialogUtil.instance.success('保存成功');
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.error('保存失败：${FoxyExceptions.message(error)}');
    }
  }
}
