import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/spell/entity/spell_proc_entity.dart';
import 'package:foxy/feature/game_data/spell/repository/spell_proc_repository.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  late _SpellProcDriver driver;
  late SpellProcRepository repository;

  setUp(() {
    driver = _SpellProcDriver(
      procs: {
        -66799: {'SpellId': -66799, 'Chance': 25.0},
        -61846: {'SpellId': -61846, 'Chance': 100.0},
        100: {'SpellId': 100, 'Chance': 10.0},
        -100: {'SpellId': -100, 'Chance': 50.0},
      },
      ranks: {61846: 61846, 61847: 61846},
    );
    repository = _Repository(Laconic(driver));
  });

  test(
    'getSpellProc resolves negative SpellId for positive spell key',
    () async {
      final result = await repository.getSpellProc(66799);

      expect(result, isNotNull);
      expect(result!.spellId, -66799);
      expect(result.chance, 25.0);
    },
  );

  test(
    'getSpellProc falls back to negative first_spell_id via spell_ranks',
    () async {
      final result = await repository.getSpellProc(61847);

      expect(result, isNotNull);
      expect(result!.spellId, -61846);
      expect(result.chance, 100.0);
    },
  );

  test('getSpellProc prefers exact positive SpellId when both exist', () async {
    final result = await repository.getSpellProc(100);

    expect(result, isNotNull);
    expect(result!.spellId, 100);
    expect(result.chance, 10.0);
  });

  test('getSpellProc queries exact negative SpellId directly', () async {
    final result = await repository.getSpellProc(-66799);

    expect(result, isNotNull);
    expect(result!.spellId, -66799);
  });

  test('storeSpellProc allows negative SpellId and rejects zero', () async {
    final stored = await repository.storeSpellProc(
      const SpellProcEntity(spellId: -12345, chance: 30),
    );

    expect(stored, -12345);
    expect(driver.procs[-12345]?['Chance'], 30.0);

    await expectLater(
      repository.storeSpellProc(const SpellProcEntity(spellId: 0)),
      throwsA(isA<InvalidPrimaryKeyException>()),
    );
  });
}

class _Repository extends SpellProcRepository {
  @override
  final Laconic laconic;

  _Repository(this.laconic);
}

class _SpellProcDriver extends Fake implements DatabaseDriver {
  final Map<int, Map<String, Object?>> procs;
  final Map<int, int> ranks;

  @override
  final SqlGrammar grammar = MysqlGrammar();

  _SpellProcDriver({required this.procs, required this.ranks});

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) async {
    final lower = sql.toLowerCase();
    if (lower.contains('spell_ranks')) {
      final spellId = params.first! as int;
      final firstSpellId = ranks[spellId];
      if (firstSpellId == null) return [];
      return [
        LaconicResult.fromMap({'first_spell_id': firstSpellId}),
      ];
    }
    if (lower.contains('spell_proc')) {
      final keys = params.whereType<int>().toSet();
      final matched = procs.entries
          .where((entry) => keys.contains(entry.key))
          .map((entry) => LaconicResult.fromMap(entry.value))
          .toList();
      return matched;
    }
    throw UnimplementedError('Unexpected select: $sql ($params)');
  }

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) async {
    final lower = sql.toLowerCase();
    if (lower.startsWith('insert into') && lower.contains('spell_proc')) {
      final spellId = params.first! as int;
      procs[spellId] = {
        'SpellId': spellId,
        'DisableEffectsMask': params[11],
        'Chance': params[13],
      };
      return;
    }
    throw UnimplementedError('Unexpected statement: $sql ($params)');
  }
}
