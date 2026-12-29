import 'package:foxy/feature/game_data/creature/entity/creature_formation_entity.dart';
import 'package:foxy/feature/game_data/creature/repository/creature_formation_repository.dart';
import 'package:foxy/feature/game_data/creature/use_case/edit_creature_formation_use_case.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy_annotation/foxy_annotation.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

part 'creature_formation_linked_list_view_model.g.dart';

@FoxyDetailViewModel(
  entity: CreatureFormationEntity,
  flags: {'groupAI'},
  skeleton: false,
)
class CreatureFormationLinkedListViewModel
    with FieldControllerMixin, _CreatureFormationLinkedListViewModelMixin {
  final _repository = GetIt.instance.get<CreatureFormationRepository>();
  final _edits = GetIt.instance.get<EditCreatureFormationUseCase>();
  final members = signal(<CreatureFormationRow>[]);
  final loading = signal(false);
  final submitting = signal(false);
  FoxyMessage? lastRefreshFailure;
  final refreshError = signal<String?>(null);
  final page = signal(1);
  late final int guid;

  int get pageSize => _repository.kPageSize;

  Future<void> disband(CreatureFormationEntity leader) => _submit(
    leader,
    ActivityActionType.delete,
    () => _edits.disband(leader.leaderGuid),
  );

  void dispose() => disposeControllers();

  Future<void> initSignals(int guid) {
    this.guid = guid;
    return refresh();
  }

  Future<void> persist(
    CreatureFormationEntity initial, {
    required bool editing,
  }) {
    final member = _collectCandidate();
    if (editing && initial.isLeader != member.isLeader) {
      throw const ValidationException(
        'cannot use the leader as another member',
      );
    }
    final known = CreatureFlags.formationOptions.fold(
      0,
      (mask, flag) => mask | flag.value,
    );
    final candidate = member.copyWith(
      groupAI: member.groupAI | (initial.groupAI & ~known),
    );
    return _submit(
      candidate,
      editing ? ActivityActionType.update : ActivityActionType.create,
      () => _edits.save(
        candidate,
        originalGuid: editing ? initial.memberGuid : null,
      ),
    );
  }

  void prepare(CreatureFormationEntity member) => _applyCandidate(member);

  Future<void> refresh() async {
    loading.value = true;
    lastRefreshFailure = null;
    refreshError.value = null;
    try {
      final rows = await _repository.formationFor(guid);
      if (isDisposed) return;
      members.value = rows;
      if ((page.value - 1) * pageSize >= rows.length) page.value = 1;
    } catch (error) {
      if (!isDisposed) {
        final failure = FoxyTexts.msg.shared.creatureFormationLinkedList
            .failedToLoadFormation(FoxyExceptions.describe(error));
        lastRefreshFailure = failure;
        refreshError.value = FoxyTexts.chinese.resolve(failure);
      }
    } finally {
      if (!isDisposed) loading.value = false;
    }
  }

  Future<void> remove(CreatureFormationEntity member) =>
      _submit(member, ActivityActionType.delete, () => _edits.remove(member));

  Future<void> _submit(
    CreatureFormationEntity member,
    ActivityActionType action,
    Future<void> Function() write,
  ) async {
    if (submitting.value) {
      throw const BusyException('operation already in progress');
    }
    submitting.value = true;
    try {
      await EntityWrittenEvent.capture(() async {
        await write();
        _logActivity(action, member);
      });
      if (!isDisposed) await refresh();
    } finally {
      if (!isDisposed) submitting.value = false;
    }
  }
}
