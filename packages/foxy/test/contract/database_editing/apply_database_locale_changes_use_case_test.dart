import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:test/test.dart';

void main() {
  late List<String> operations;
  late ApplyDatabaseLocaleChangesUseCase useCase;

  setUp(() {
    operations = [];
    useCase = ApplyDatabaseLocaleChangesUseCase(
      transaction: _RecordingTransaction(operations),
    );
  });

  test('The transaction releases deleted keys before updates and inserts, then commits', () async {
    await useCase.execute(
      creations: ['deDE'],
      deletions: ['frFR'],
      updates: {'zhCN': 'frFR'},
      destroy: (key) async => operations.add('delete $key'),
      update: (key, value) async => operations.add('update $key to $value'),
      store: (value) async => operations.add('insert $value'),
    );

    expect(operations, [
      'begin',
      'delete frFR',
      'update zhCN to frFR',
      'insert deDE',
      'commit',
    ]);
  });

  test('A failed update aborts the batch, rolls back, and propagates the original exception', () async {
    const failure = RecordNotFoundException('locale row not found');
    await expectLater(
      useCase.execute(
        creations: ['deDE'],
        deletions: ['frFR'],
        updates: {'zhCN': 'frFR'},
        destroy: (key) async => operations.add('delete $key'),
        update: (key, value) async {
          operations.add('update $key to $value');
          throw failure;
        },
        store: (value) async => operations.add('insert $value'),
      ),
      throwsA(same(failure)),
    );

    expect(operations, [
      'begin',
      'delete frFR',
      'update zhCN to frFR',
      'rollback',
    ]);
  });

  test(
    'publishes activity log events when database or DBC locales change',
    () async {
      final eventBus = EventBus(sync: true);
      addTearDown(eventBus.destroy);
      final events = <EntityWrittenEvent>[];
      eventBus.on<EntityWrittenEvent>().listen(events.add);
      final loggedUseCase = ApplyDatabaseLocaleChangesUseCase(
        transaction: _RecordingTransaction(operations),
        eventBus: eventBus,
        resolveMessage: FoxyTexts.chinese.resolve,
      );

      await loggedUseCase.execute(
        creations: ['zhCN'],
        deletions: const <String>[],
        updates: const <String, String>{},
        destroy: (_) async {},
        update: (_, _) async {},
        store: (locale) async {
          ActivityLogCapture.current?.record(
            table: 'creature_template_locale',
            beforeKey: null,
            afterKey: {'entry': 42, 'locale': locale},
          );
        },
      );

      await loggedUseCase.saveDbcLocale(
        tableName: 'foxy.dbc_spell',
        id: 100,
        fieldLabel: DbcLocaleFields.spellName.label,
        save: () async {
          ActivityLogCapture.current?.record(
            table: 'foxy.dbc_spell',
            beforeKey: {'ID': 100},
            afterKey: {'ID': 100},
            before: {'Name_lang_zhCN': 'old'},
            after: {'Name_lang_zhCN': 'new'},
            columns: const ['Name_lang_zhCN'],
          );
        },
      );

      expect(events, hasLength(2));
      expect(events.first.log.module, 'creature_template_locale');
      expect(events.first.log.actionType, ActivityActionType.create);
      expect(events.last.log.module, 'dbc_spell');
      expect(events.last.log.actionType, ActivityActionType.update);
      expect(
        events.last.log.entityName,
        '#100 (${FoxyTexts.chinese.resolve(DbcLocaleFields.spellName.label)})',
      );
    },
  );

  test('saveDbcLocale falls back to FoxyMessage.key when resolveMessage is omitted', () async {
    final eventBus = EventBus(sync: true);
    addTearDown(eventBus.destroy);
    final events = <EntityWrittenEvent>[];
    eventBus.on<EntityWrittenEvent>().listen(events.add);
    final fallbackUseCase = ApplyDatabaseLocaleChangesUseCase(
      transaction: _RecordingTransaction(operations),
      eventBus: eventBus,
    );

    await fallbackUseCase.saveDbcLocale(
      tableName: 'foxy.dbc_spell',
      id: 200,
      fieldLabel: DbcLocaleFields.spellName.label,
      save: () async {},
    );

    expect(events, hasLength(1));
    expect(
      events.single.log.entityName,
      '#200 (${DbcLocaleFields.spellName.label.key})',
    );
  });
}

final class _RecordingTransaction extends DatabaseTransaction {
  final List<String> operations;

  _RecordingTransaction(this.operations);

  @override
  Future<T> runTransaction<T>(Future<T> Function() action) async {
    operations.add('begin');
    try {
      final result = await action();
      operations.add('commit');
      return result;
    } catch (_) {
      operations.add('rollback');
      rethrow;
    }
  }
}
