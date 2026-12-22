import 'package:foxy_core/src/exception/foxy_exceptions.dart';
import 'package:foxy_core/src/release_channel.dart';
import 'package:laconic/laconic.dart';
import 'package:laconic_mysql/laconic_mysql.dart';

class Database {
  /// World database used when none is configured.
  ///
  /// A blank name is sent as-is in the handshake; MySQL accepts the
  /// connection with no default schema, and every unqualified query then
  /// fails with "No database selected" (1046).
  static const defaultDatabase = 'acore_world';

  static const foxySchema = ReleaseChannel.installed == ReleaseChannel.nightly
      ? 'foxy_nightly'
      : 'foxy';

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
    _laconic = open(config, onQuery: onQuery);
    _config = config;
  }

  /// All connections, including those opened by DBC workers, use the same
  /// physical schema. The configured default database stays the world DB.
  static Laconic open(
    MysqlConfig config, {
    void Function(LaconicQuery)? onQuery,
  }) {
    final driver = MysqlDriver(config);
    return ReleaseChannel.installed == ReleaseChannel.nightly
        ? _NightlyConnection(driver, listen: onQuery)
        : Laconic(driver, listen: onQuery);
  }
}

/// Generated repositories, reference graphs and activity records share
/// logical table IDs (foxy.*). Resolve the qualifier only at SQL execution,
/// leaving bound values, quoted strings and other identifiers untouched.
final class _NightlyConnection extends Laconic {
  static final _token = RegExp(
    r"""'(?:''|\\.|[^'\\])*'|"(?:""|\\.|[^"\\])*"|/\*[\s\S]*?\*/|(?:--\s|#)[^\r\n]*|"""
    r'(`foxy`|(?<![\w$])foxy)(?=\s*\.)|`(?:``|[^`])*`',
    caseSensitive: false,
  );

  _NightlyConnection(super.driver, {super.listen});

  @override
  Future<int> affectingStatement(
    String sql, [
    List<Object?> params = const [],
  ]) => super.affectingStatement(_resolve(sql), params);

  @override
  Future<int> insertAndGetId(String sql, [List<Object?> params = const []]) =>
      super.insertAndGetId(_resolve(sql), params);

  @override
  Future<List<LaconicResult>> select(
    String sql, [
    List<Object?> params = const [],
  ]) => super.select(_resolve(sql), params);

  @override
  Future<void> statement(String sql, [List<Object?> params = const []]) =>
      super.statement(_resolve(sql), params);

  static String _resolve(String sql) => sql.replaceAllMapped(
    _token,
    (match) => match[1] == null ? match[0]! : Database.foxySchema,
  );
}
