import 'package:foxy_core/src/exception/foxy_exceptions.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

class Database {
  /// World database used when none is configured.
  ///
  /// A blank name is sent as-is in the handshake; MySQL accepts the
  /// connection with no default schema, and every unqualified query then
  /// fails with "No database selected" (1046).
  static const defaultDatabase = 'acore_world';

  static final instance = Database._();
  Laconic? _laconic;
  MysqlConfig? _config;

  Database._();

  MysqlConfig? get config => _config;

  /// Active MySQL configuration for opening connections (including background
  /// data-sync workers). Throws [DatabaseNotConnectedException] when not
  /// connected.
  MysqlConfig get effectiveConfig {
    final config = _config;
    if (config == null) {
      throw DatabaseNotConnectedException(
        'database not connected; call Database.instance.connect() first',
      );
    }
    return config;
  }

  Laconic get laconic {
    if (_laconic == null) {
      throw DatabaseNotConnectedException(
        'database not connected; call Database.instance.connect() first',
      );
    }
    return _laconic!;
  }

  Future<void> close() async {
    await _laconic?.close();
    _laconic = null;
    _config = null;
  }

  Future<void> connect(
    MysqlConfig config, {
    void Function(LaconicQuery)? onQuery,
  }) async {
    await _laconic?.close();
    _laconic = Laconic(MysqlDriver(config), listen: onQuery);
    _config = config;
  }
}
