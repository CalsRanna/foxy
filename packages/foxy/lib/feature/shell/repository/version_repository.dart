import 'package:foxy/feature/shell/entity/version_entity.dart';
import 'package:foxy_core/foxy_core.dart';

class VersionRepository with RepositoryMixin {
  static const _table = 'version';

  Future<void> connect() async {
    await laconic.statement('select version()');
  }

  Future<String?> getDatabaseVersion() async {
    final rows = await laconic.select('select version() as version');
    if (rows.isEmpty) return null;
    final raw = rows.first.toMap()['version']?.toString().trim();
    if (raw == null || raw.isEmpty) return null;
    return raw;
  }

  Future<VersionEntity> getVersion() async {
    var result = await laconic.table(_table).first();
    return VersionEntity.fromJson(result.toMap());
  }
}
