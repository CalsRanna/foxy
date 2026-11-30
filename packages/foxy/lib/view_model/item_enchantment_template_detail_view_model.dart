import 'dart:async';

import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/item_enchantment_template_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/item_enchantment_template_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'item_enchantment_template_detail_view_model.g.dart';

@FoxyDetailViewModel()
class ItemEnchantmentTemplateDetailViewModel
    with FieldControllerMixin, _ItemEnchantmentTemplateDetailViewModelMixin {
  final referenceKind = signal(ItemEnchantmentReferenceKind.unbound);

  int _referenceKindToken = 0;
  int? _lastQueriedEntry;
  bool _suppressEntrySync = false;

  ItemEnchantmentTemplateDetailViewModel() {
    entryController.addListener(_onEntryChanged);
  }

  @override
  void dispose() {
    entryController.removeListener(_onEntryChanged);
    super.dispose();
  }

  @override
  Future<void> initSignals({ItemEnchantmentTemplateKey? key}) async {
    _suppressEntrySync = true;
    try {
      await super.initSignals(key: key);
    } finally {
      _suppressEntrySync = false;
    }
    if (!isDisposed) {
      await _syncReferenceKind(force: true);
    }
  }

  void _onEntryChanged() {
    if (_suppressEntrySync || isDisposed) return;
    unawaited(_syncReferenceKind());
  }

  Future<void> _syncReferenceKind({bool force = false}) async {
    final int entry;
    try {
      entry = entryController.collect();
    } on FormatException {
      _referenceKindToken++;
      _lastQueriedEntry = null;
      referenceKind.value = ItemEnchantmentReferenceKind.unbound;
      return;
    }
    if (entry <= 0) {
      _referenceKindToken++;
      _lastQueriedEntry = entry;
      referenceKind.value = ItemEnchantmentReferenceKind.unbound;
      return;
    }
    if (!force && entry == _lastQueriedEntry) return;
    _lastQueriedEntry = entry;
    final token = ++_referenceKindToken;
    try {
      final resolved = await _repository.resolveReferenceKind(entry);
      if (token != _referenceKindToken || isDisposed) return;
      referenceKind.value = resolved;
    } catch (error, stackTrace) {
      if (token != _referenceKindToken || isDisposed) return;
      referenceKind.value = ItemEnchantmentReferenceKind.unbound;
      LoggerUtil.instance.w(
        'Failed to resolve item enchantment reference kind for entry $entry',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
