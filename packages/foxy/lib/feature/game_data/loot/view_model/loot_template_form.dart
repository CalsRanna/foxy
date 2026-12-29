import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:signals/signals.dart';

/// Form fields shared by standalone loot editors. Each generated ViewModel
/// owns its repository, entity and persisted key.
mixin LootTemplateForm on FieldControllerMixin {
  final hasReference = signal(false);

  DoubleFieldController get chanceController;
  StringFieldController get commentController;
  IntFieldController get entryController;
  ReadonlySignal<FoxyMessage?> get errorMessage;
  IntFieldController get groupIdController;
  IntFieldController get itemController;
  ReadonlySignal<bool> get loading;
  FlagFieldController get lootModeController;
  IntFieldController get maxCountController;
  IntFieldController get minCountController;
  EnumFieldController<int> get questRequiredController;
  IntFieldController get referenceController;
  ReadonlySignal<bool> get submitting;

  void bindReference() {
    referenceController.addListener(_syncReferenceState);
  }

  @override
  void disposeControllers() {
    referenceController.removeListener(_syncReferenceState);
    super.disposeControllers();
  }

  Future<void> persist();

  void _syncReferenceState() {
    try {
      final value = referenceController.collect() != 0;
      hasReference.value = value;
      if (value && questRequiredController.collect() != 0) {
        questRequiredController.init(0);
      }
    } on FormatException {
      hasReference.value = false;
    }
  }
}
