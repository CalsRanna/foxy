import 'dart:math';

import 'package:foxy/entity/activity_log_entity.dart';
import 'package:foxy/entity/player_create_info_cast_spell_entity.dart';
import 'package:foxy/entity/player_create_info_entity.dart';
import 'package:foxy/event/entity_written_event.dart';
import 'package:foxy/event/event_bus.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/repository/player_create_info_cast_spell_repository.dart';
import 'package:foxy/view_model/form/field_controller.dart';
import 'package:foxy_annotation/form_annotations.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'player_create_info_cast_spell_linked_list_view_model.g.dart';

@FoxyDetailViewModel(flags: {'classMask', 'raceMask'}, skeleton: false)
class PlayerCreateInfoCastSpellLinkedListViewModel
    with
        FieldControllerMixin,
        _PlayerCreateInfoCastSpellLinkedListViewModelMixin {
  final _repository = GetIt.instance.get<PlayerCreateInfoCastSpellRepository>();

  final linkKey = signal<PlayerCreateInfoKey?>(null);
  final items = signal<List<BriefPlayerCreateInfoCastSpellEntity>>([]);
  final editingKey = signal<PlayerCreateInfoCastSpellKey?>(null);
  final selectedKey = signal<PlayerCreateInfoCastSpellKey?>(null);
  final page = signal(1);
  final total = signal(0);
  final queryVersion = signal(0);
  final loading = signal(false);
  final submitting = signal(false);
  final errorMessage = signal<String?>(null);
  final refreshError = signal<String?>(null);

  int _refreshToken = 0;
  int _interactionToken = 0;

  Future<void> create() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final token = ++_interactionToken;
    errorMessage.value = null;
    try {
      final candidate = await _repository.createPlayerCreateInfoCastSpell(
        link.race,
        link.class_,
      );
      if (token != _interactionToken || linkKey.value != link) return;
      editingKey.value = null;
      selectedKey.value = null;
      _applyCandidate(candidate);
    } catch (error) {
      if (token != _interactionToken || linkKey.value != link) {
        return;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    }
  }

  Future<void> destroy(PlayerCreateInfoCastSpellKey key) =>
      EntityWrittenEvent.capture(() async {
        if (submitting.value) {
          throw BusyException('operation already in progress');
        }
        final link = linkKey.value;
        if (link == null) {
          throw LinkNotLoadedException('link record not loaded');
        }
        final token = ++_interactionToken;
        submitting.value = true;
        errorMessage.value = null;
        try {
          await _repository.destroyPlayerCreateInfoCastSpell(key);
          try {
            _logActivity(
              ActivityActionType.delete,
              const PlayerCreateInfoCastSpellEntity(),
            );
          } catch (_) {
            // Activity log is best-effort; failure (e.g. not registered in
            // tests) must not affect the main flow.
          }
          if (token != _interactionToken || linkKey.value != link) return;
          await _refresh();
        } catch (error) {
          if (token != _interactionToken || linkKey.value != link) {
            return;
          }
          errorMessage.value = FoxyExceptions.message(error);
          rethrow;
        } finally {
          submitting.value = false;
        }
      });

  void dispose() => disposeControllers();

  Future<void> edit(PlayerCreateInfoCastSpellKey key) async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final token = ++_interactionToken;
    editingKey.value = key;
    selectedKey.value = key;
    loading.value = true;
    errorMessage.value = null;
    try {
      final candidate = await _repository.getPlayerCreateInfoCastSpell(key);
      if (token != _interactionToken || linkKey.value != link) return;
      if (candidate == null) {
        throw RecordNotFoundException('record not found');
      }
      _applyCandidate(candidate);
    } catch (error) {
      if (token != _interactionToken || linkKey.value != link) {
        return;
      }
      editingKey.value = null;
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      if (token == _interactionToken) loading.value = false;
    }
  }

  Future<void> initSignals({required PlayerCreateInfoKey linkKey}) =>
      setLinkKey(linkKey);

  Future<void> paginate(int page) async {
    _interactionToken++;
    this.page.value = page;
    queryVersion.value++;
    await _refresh();
  }

  Future<void> persist() => EntityWrittenEvent.capture(() async {
    if (submitting.value) throw BusyException('operation already in progress');
    final link = linkKey.value;
    if (link == null) {
      throw LinkNotLoadedException('link record not loaded');
    }
    final candidate = _collectCandidate();
    final originalKey = editingKey.value;
    final token = ++_interactionToken;
    submitting.value = true;
    errorMessage.value = null;
    try {
      if (originalKey == null) {
        await _repository.storePlayerCreateInfoCastSpell(candidate);
      } else {
        await _repository.updatePlayerCreateInfoCastSpell(
          originalKey,
          candidate,
        );
      }
      _logActivity(
        originalKey == null
            ? ActivityActionType.create
            : ActivityActionType.update,
        candidate,
      );
      if (token != _interactionToken || linkKey.value != link) return;
      await _refresh();
    } catch (error) {
      if (token != _interactionToken || linkKey.value != link) {
        return;
      }
      errorMessage.value = FoxyExceptions.message(error);
      rethrow;
    } finally {
      submitting.value = false;
    }
  });

  Future<void> setLinkKey(PlayerCreateInfoKey linkKey) async {
    _interactionToken++;
    if (this.linkKey.value != linkKey) {
      page.value = 1;
      queryVersion.value++;
    }
    this.linkKey.value = linkKey;
    editingKey.value = null;
    selectedKey.value = null;
    _applyCandidate(const PlayerCreateInfoCastSpellEntity());
    await _refresh();
  }

  Future<void> _refresh() async {
    final link = linkKey.value;
    if (link == null) return;
    final currentPage = page.value;
    final token = ++_refreshToken;
    loading.value = true;
    errorMessage.value = null;
    refreshError.value = null;
    try {
      final count = await _repository.countPlayerCreateInfoCastSpells(
        link.race,
        link.class_,
      );
      if (token != _refreshToken) return;
      final lastPage = max(1, (count / _repository.kPageSize).ceil());
      final nextPage = min(currentPage, lastPage);
      final data = await _repository.getBriefPlayerCreateInfoCastSpells(
        link.race,
        link.class_,
        page: nextPage,
      );
      if (token != _refreshToken) return;
      if (nextPage != currentPage) queryVersion.value++;
      page.value = nextPage;
      items.value = data;
      total.value = count;
      editingKey.value = null;
      selectedKey.value = null;
    } catch (error, stackTrace) {
      if (token != _refreshToken) return;
      LoggerUtil.instance.e(
        'Failed to refresh linked list',
        error: error,
        stackTrace: stackTrace,
      );
      errorMessage.value = FoxyExceptions.message(error);
      refreshError.value = errorMessage.value;
    } finally {
      if (token == _refreshToken) loading.value = false;
    }
  }
}
