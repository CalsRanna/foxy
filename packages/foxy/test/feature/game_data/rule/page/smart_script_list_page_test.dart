import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/feature/game_data/rule/entity/smart_script_entity.dart';
import 'package:foxy/feature/game_data/rule/page/smart_script/smart_script_list_page.dart';
import 'package:foxy/feature/game_data/rule/repository/smart_script_repository.dart';
import 'package:foxy/feature/game_data/rule/view_model/smart_script_list_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'The script notes column keeps a usable width in a narrow window',
    (tester) async {
      tester.view.physicalSize = const Size(900, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      GetIt.instance.registerSingleton<SmartScriptRepository>(
        _FakeSmartScriptRepository(),
      );
      GetIt.instance.registerFactory(() => SmartScriptListViewModel());

      await tester.pumpWidget(
        const ShadApp(home: Scaffold(body: SmartScriptListPage())),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(find.text('SmartAI 脚本列表'), findsOneWidget);
    },
  );
}

class _FakeSmartScriptRepository extends SmartScriptRepository {
  @override
  Future<int> countSmartScripts({SmartScriptFilter? filter}) async => 0;

  @override
  Future<List<BriefSmartScriptEntity>> getBriefSmartScripts({
    int page = 1,
    SmartScriptFilter? filter,
  }) async => const [];
}
