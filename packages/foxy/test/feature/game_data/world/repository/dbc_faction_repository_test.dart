import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/repository/dbc_faction_repository.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  late _DbcFactionDriver driver;
  late DbcFactionRepository repository;

  setUp(() {
    driver = _DbcFactionDriver();
    repository = _Repository(Laconic(driver));
  });

  test('name filter is a substring search, not equality', () async {
    await repository.countDbcFactions(
      filter: const DbcFactionFilter(name: 'Stormwind'),
    );

    expect(driver.queries.single.toLowerCase(), contains('like'));
    expect(driver.params.single, ['%Stormwind%']);
  });

  test('name wildcards are escaped', () async {
    await repository.countDbcFactions(
      filter: const DbcFactionFilter(name: '50%'),
    );

    expect(driver.params.single, [r'%50\%%']);
  });

  test('id filter stays an exact match on the numeric column', () async {
    await repository.countDbcFactions(filter: const DbcFactionFilter(id: '72'));

    final sql = driver.queries.single;
    expect(sql.toLowerCase(), isNot(contains('like')));
    expect(driver.params.single, [72]);
  });
}

class _DbcFactionDriver extends Fake implements DatabaseDriver {
  @override
  final SqlGrammar grammar = MysqlGrammar();

  final queries = <String>[];
  final params = <List<Object?>>[];

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> parameters = const [],
  ]) async {
    queries.add(sql);
    params.add(parameters);
    return [
      LaconicResult.fromMap({'aggregate': 0}),
    ];
  }
}

class _Repository extends DbcFactionRepository {
  @override
  final Laconic laconic;

  _Repository(this.laconic);
}
