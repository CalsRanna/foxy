import 'package:foxy/feature/shell/entity/version_entity.dart';
import 'package:foxy_core/foxy_core.dart';

class VersionRepository with RepositoryMixin {
  static const _table = 'version';
  Future<void> connect() async {
    await laconic.statement('select version()');
  }

  Future<VersionEntity> getVersion() async {
    var result = await laconic.table(_table).first();
    return VersionEntity.fromJson(result.toMap());
  }
}
