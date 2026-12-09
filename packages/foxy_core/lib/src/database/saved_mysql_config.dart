import 'package:laconic_mysql/laconic_mysql.dart';

abstract final class SavedMysqlConfig {
  /// World database used when none is configured.
  ///
  /// A blank name is sent as-is in the handshake; MySQL accepts the
  /// connection with no default schema, and every unqualified query then
  /// fails with "No database selected" (1046).
  static const defaultDatabase = 'acore_world';

  static MysqlConfig fromMap(Map<String, Object?> config) {
    final port = config['port'];
    final useSsl = config['use_ssl'] == true;
    final database = config['database']?.toString().trim() ?? '';
    return MysqlConfig(
      host: config['host']?.toString() ?? '127.0.0.1',
      port: port is int ? port : int.tryParse(port?.toString() ?? '') ?? 3306,
      database: database.isEmpty ? defaultDatabase : database,
      username: config['username']?.toString() ?? 'acore',
      password: config['password']?.toString() ?? 'acore',
      useSsl: useSsl,
      // Non-TLS caching_sha2_password authentication needs the server key.
      allowPublicKeyRetrieval: !useSsl,
    );
  }
}
