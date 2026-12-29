// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holiday_detail_view_model.dart';

mixin _HolidayDetailViewModelMixin on FieldControllerMixin {
  final _repository = GetIt.instance.get<HolidayRepository>();

  final entity = signal<HolidayEntity?>(null);

  final persistedKey = signal<int?>(null);

  final loading = signal(false);

  final submitting = signal(false);

  final errorMessage = signal<FoxyMessage?>(null);

  late final idController = registerController(IntFieldController());
  late final duration0Controller = registerController(IntFieldController());
  late final duration1Controller = registerController(IntFieldController());
  late final duration2Controller = registerController(IntFieldController());
  late final duration3Controller = registerController(IntFieldController());
  late final duration4Controller = registerController(IntFieldController());
  late final duration5Controller = registerController(IntFieldController());
  late final duration6Controller = registerController(IntFieldController());
  late final duration7Controller = registerController(IntFieldController());
  late final duration8Controller = registerController(IntFieldController());
  late final duration9Controller = registerController(IntFieldController());
  late final date0Controller = registerController(IntFieldController());
  late final date1Controller = registerController(IntFieldController());
  late final date2Controller = registerController(IntFieldController());
  late final date3Controller = registerController(IntFieldController());
  late final date4Controller = registerController(IntFieldController());
  late final date5Controller = registerController(IntFieldController());
  late final date6Controller = registerController(IntFieldController());
  late final date7Controller = registerController(IntFieldController());
  late final date8Controller = registerController(IntFieldController());
  late final date9Controller = registerController(IntFieldController());
  late final date10Controller = registerController(IntFieldController());
  late final date11Controller = registerController(IntFieldController());
  late final date12Controller = registerController(IntFieldController());
  late final date13Controller = registerController(IntFieldController());
  late final date14Controller = registerController(IntFieldController());
  late final date15Controller = registerController(IntFieldController());
  late final date16Controller = registerController(IntFieldController());
  late final date17Controller = registerController(IntFieldController());
  late final date18Controller = registerController(IntFieldController());
  late final date19Controller = registerController(IntFieldController());
  late final date20Controller = registerController(IntFieldController());
  late final date21Controller = registerController(IntFieldController());
  late final date22Controller = registerController(IntFieldController());
  late final date23Controller = registerController(IntFieldController());
  late final date24Controller = registerController(IntFieldController());
  late final date25Controller = registerController(IntFieldController());
  late final regionController = registerController(IntFieldController());
  late final loopingController = registerController(IntFieldController());
  late final calendarFlags0Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags1Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags2Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags3Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags4Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags5Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags6Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags7Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags8Controller = registerController(
    IntFieldController(),
  );
  late final calendarFlags9Controller = registerController(
    IntFieldController(),
  );
  late final holidayNameIdController = registerController(IntFieldController());
  late final holidayDescriptionIdController = registerController(
    IntFieldController(),
  );
  late final textureFileNameController = registerController(
    StringFieldController(),
  );
  late final priorityController = registerController(IntFieldController());
  late final calendarFilterTypeController = registerController(
    IntFieldController(),
  );
  late final flagsController = registerController(IntFieldController());

  @override
  bool get canSave => !loading.value && entity.value != null;

  @override
  String get formTableName => 'foxy.dbc_holidays';

  void dispose() {
    disposeControllers();
  }

  Future<void> initSignals({int? key}) async {
    loading.value = true;
    errorMessage.value = null;
    try {
      if (key == null) {
        final blank = await _repository.createHoliday();
        if (isDisposed) return;
        entity.value = blank;
        _applyCandidate(blank);
        persistedKey.value = null;
        return;
      }
      final result = await _repository.getHoliday(key);
      if (result == null) {
        throw RecordNotFoundException('record not found');
      }
      if (isDisposed) return;
      entity.value = result;
      _applyCandidate(result);
      persistedKey.value = key;
    } catch (error, stackTrace) {
      entity.value = null;
      errorMessage.value = FoxyExceptions.describe(error);
      LoggerUtil.instance.e(
        'Failed to load details',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (!canSave) {
      throw RecordNotFoundException('detail not loaded');
    }
    if (submitting.value) {
      throw BusyException('operation already in progress');
    }
    submitting.value = true;
    errorMessage.value = null;
    try {
      var candidate = _collectCandidate();
      final originalKey = persistedKey.value;
      final action = originalKey == null
          ? ActivityActionType.create
          : ActivityActionType.update;
      if (originalKey == null) {
        final storedKey = await _repository.storeHoliday(candidate);
        persistedKey.value = storedKey;
        if (storedKey != candidate.id) {
          candidate = candidate.copyWith(id: storedKey);
          applyStoredKey(idController, storedKey);
        }
      } else {
        await _repository.updateHoliday(originalKey, candidate);
        persistedKey.value = candidate.id;
      }
      entity.value = candidate;
      _logActivity(action, candidate);
    } catch (error) {
      errorMessage.value = FoxyExceptions.describe(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  void _afterApplyCandidate(HolidayEntity holiday) {}

  void _applyCandidate(HolidayEntity holiday) {
    idController.init(holiday.id);
    duration0Controller.init(holiday.duration0);
    duration1Controller.init(holiday.duration1);
    duration2Controller.init(holiday.duration2);
    duration3Controller.init(holiday.duration3);
    duration4Controller.init(holiday.duration4);
    duration5Controller.init(holiday.duration5);
    duration6Controller.init(holiday.duration6);
    duration7Controller.init(holiday.duration7);
    duration8Controller.init(holiday.duration8);
    duration9Controller.init(holiday.duration9);
    date0Controller.init(holiday.date0);
    date1Controller.init(holiday.date1);
    date2Controller.init(holiday.date2);
    date3Controller.init(holiday.date3);
    date4Controller.init(holiday.date4);
    date5Controller.init(holiday.date5);
    date6Controller.init(holiday.date6);
    date7Controller.init(holiday.date7);
    date8Controller.init(holiday.date8);
    date9Controller.init(holiday.date9);
    date10Controller.init(holiday.date10);
    date11Controller.init(holiday.date11);
    date12Controller.init(holiday.date12);
    date13Controller.init(holiday.date13);
    date14Controller.init(holiday.date14);
    date15Controller.init(holiday.date15);
    date16Controller.init(holiday.date16);
    date17Controller.init(holiday.date17);
    date18Controller.init(holiday.date18);
    date19Controller.init(holiday.date19);
    date20Controller.init(holiday.date20);
    date21Controller.init(holiday.date21);
    date22Controller.init(holiday.date22);
    date23Controller.init(holiday.date23);
    date24Controller.init(holiday.date24);
    date25Controller.init(holiday.date25);
    regionController.init(holiday.region);
    loopingController.init(holiday.looping);
    calendarFlags0Controller.init(holiday.calendarFlags0);
    calendarFlags1Controller.init(holiday.calendarFlags1);
    calendarFlags2Controller.init(holiday.calendarFlags2);
    calendarFlags3Controller.init(holiday.calendarFlags3);
    calendarFlags4Controller.init(holiday.calendarFlags4);
    calendarFlags5Controller.init(holiday.calendarFlags5);
    calendarFlags6Controller.init(holiday.calendarFlags6);
    calendarFlags7Controller.init(holiday.calendarFlags7);
    calendarFlags8Controller.init(holiday.calendarFlags8);
    calendarFlags9Controller.init(holiday.calendarFlags9);
    holidayNameIdController.init(holiday.holidayNameId);
    holidayDescriptionIdController.init(holiday.holidayDescriptionId);
    textureFileNameController.init(holiday.textureFileName);
    priorityController.init(holiday.priority);
    calendarFilterTypeController.init(holiday.calendarFilterType);
    flagsController.init(holiday.flags);
    _afterApplyCandidate(holiday);
  }

  HolidayEntity _collectCandidate() {
    return HolidayEntity(
      id: idController.collect(),
      duration0: duration0Controller.collect(),
      duration1: duration1Controller.collect(),
      duration2: duration2Controller.collect(),
      duration3: duration3Controller.collect(),
      duration4: duration4Controller.collect(),
      duration5: duration5Controller.collect(),
      duration6: duration6Controller.collect(),
      duration7: duration7Controller.collect(),
      duration8: duration8Controller.collect(),
      duration9: duration9Controller.collect(),
      date0: date0Controller.collect(),
      date1: date1Controller.collect(),
      date2: date2Controller.collect(),
      date3: date3Controller.collect(),
      date4: date4Controller.collect(),
      date5: date5Controller.collect(),
      date6: date6Controller.collect(),
      date7: date7Controller.collect(),
      date8: date8Controller.collect(),
      date9: date9Controller.collect(),
      date10: date10Controller.collect(),
      date11: date11Controller.collect(),
      date12: date12Controller.collect(),
      date13: date13Controller.collect(),
      date14: date14Controller.collect(),
      date15: date15Controller.collect(),
      date16: date16Controller.collect(),
      date17: date17Controller.collect(),
      date18: date18Controller.collect(),
      date19: date19Controller.collect(),
      date20: date20Controller.collect(),
      date21: date21Controller.collect(),
      date22: date22Controller.collect(),
      date23: date23Controller.collect(),
      date24: date24Controller.collect(),
      date25: date25Controller.collect(),
      region: regionController.collect(),
      looping: loopingController.collect(),
      calendarFlags0: calendarFlags0Controller.collect(),
      calendarFlags1: calendarFlags1Controller.collect(),
      calendarFlags2: calendarFlags2Controller.collect(),
      calendarFlags3: calendarFlags3Controller.collect(),
      calendarFlags4: calendarFlags4Controller.collect(),
      calendarFlags5: calendarFlags5Controller.collect(),
      calendarFlags6: calendarFlags6Controller.collect(),
      calendarFlags7: calendarFlags7Controller.collect(),
      calendarFlags8: calendarFlags8Controller.collect(),
      calendarFlags9: calendarFlags9Controller.collect(),
      holidayNameId: holidayNameIdController.collect(),
      holidayDescriptionId: holidayDescriptionIdController.collect(),
      textureFileName: textureFileNameController.collect(),
      priority: priorityController.collect(),
      calendarFilterType: calendarFilterTypeController.collect(),
      flags: flagsController.collect(),
    );
  }

  /// Fires the activity-log event after a write; persistence is handled by
  /// the single ActivityLogListener aspect.
  void _logActivity(ActivityActionType action, HolidayEntity holiday) {
    EntityWrittenEvent.publish(
      GetIt.instance.get<EventBus>(),
      ActivityLogEntity(
        module: 'dbc_holidays',
        actionType: action,
        entityName: 'Holiday ${holiday.id}',
        createdAt: DateTime.now(),
      ),
    );
  }
}
