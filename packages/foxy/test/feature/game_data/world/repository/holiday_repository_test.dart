import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/world/repository/holiday_repository.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

void main() {
  late _HolidayDriver driver;
  late HolidayRepository repository;

  setUp(() {
    driver = _HolidayDriver();
    repository = _Repository(Laconic(driver));
  });

  test('texture name filter is a substring search, not equality', () async {
    await repository.countHolidays(
      filter: const HolidayFilter(textureFileName: 'festival'),
    );

    expect(driver.queries.single.toLowerCase(), contains('like'));
    expect(driver.params.single, ['%festival%']);
  });

  test('texture name wildcards are escaped', () async {
    await repository.countHolidays(
      filter: const HolidayFilter(textureFileName: '50%_off'),
    );

    expect(driver.params.single, [r'%50\%\_off%']);
  });

  test('id filter stays an exact match on the numeric column', () async {
    await repository.countHolidays(filter: const HolidayFilter(id: '42'));

    final sql = driver.queries.single;
    expect(sql.toLowerCase(), isNot(contains('like')));
    expect(driver.params.single, [42]);
  });
}

class _HolidayDriver extends Fake implements DatabaseDriver {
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

class _Repository extends HolidayRepository {
  @override
  final Laconic laconic;

  _Repository(this.laconic);
}
