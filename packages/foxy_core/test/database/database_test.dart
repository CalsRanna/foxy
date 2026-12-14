import 'package:foxy_core/foxy_core.dart';
import 'package:laconic_mysql/laconic_mysql.dart';
import 'package:test/test.dart';

void main() {
  tearDown(() async {
    await Database.instance.close();
  });

  test(
    'effectiveConfig throws DatabaseNotConnectedException before connect',
    () {
      expect(
        () => Database.instance.effectiveConfig,
        throwsA(isA<DatabaseNotConnectedException>()),
      );
    },
  );

  test(
    'effectiveConfig returns the active config and clears after close',
    () async {
      const config = MysqlConfig(
        host: '127.0.0.1',
        port: 13306,
        database: 'custom_world',
        username: 'tester',
        password: 'secret',
        useSsl: false,
      );

      await Database.instance.connect(config);
      expect(Database.instance.effectiveConfig, same(config));

      await Database.instance.close();
      expect(
        () => Database.instance.effectiveConfig,
        throwsA(isA<DatabaseNotConnectedException>()),
      );
    },
  );
}
