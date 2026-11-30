import 'package:foxy/infrastructure/database/migration_runner.dart';
import 'package:laconic/laconic.dart';

class Migration202611300005 implements Migration {
  @override
  String get name => 'migration_202611300005';

  @override
  Future<void> migrate(Laconic laconic) async {
    await laconic
        .table('foxy.features')
        .where('router_menu', 'emoteTextData')
        .update({'name': '表情文本数据'});
  }
}
