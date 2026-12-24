import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foxy/app/router/router.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/dialogue/entity/emote_text_entity.dart';
import 'package:foxy/feature/game_data/dialogue/page/emote_text/emote_text_list_page.dart';
import 'package:foxy/feature/game_data/dialogue/repository/emote_text_repository.dart';
import 'package:foxy/feature/game_data/dialogue/view_model/emote_text_list_view_model.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:get_it/get_it.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async => GetIt.instance.reset());

  testWidgets(
    'Unmounting EmoteTextListPage while copy or delete confirm dialog is open skips repository calls',
    (tester) async {
      final repo = _FakeEmoteTextListRepository();
      GetIt.instance.registerSingleton(FoxyStateViewModel());
      GetIt.instance.registerSingleton<EventBus>(EventBus(sync: true));
      GetIt.instance.registerSingleton<RouterFacade>(RouterFacade());
      GetIt.instance.registerSingleton<EmoteTextRepository>(repo);
      GetIt.instance.registerFactory(() => EmoteTextListViewModel());

      final visible = ValueNotifier<bool>(true);
      addTearDown(visible.dispose);

      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ShadApp(
          navigatorKey: FoxyRouter.router.navigatorKey,
          home: Scaffold(
            body: ValueListenableBuilder<bool>(
              valueListenable: visible,
              builder: (_, show, _) =>
                  show ? const EmoteTextListPage() : const SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('WAVE'), findsOneWidget);

      // Unmount while delete confirmation dialog is open, then confirm.
      await tester.tapAt(
        tester.getCenter(find.text('WAVE')),
        buttons: kSecondaryMouseButton,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('删除'));
      await tester.pumpAndSettle();
      expect(find.text('确认删除'), findsOneWidget);

      visible.value = false;
      await tester.pump();
      await tester.tap(find.widgetWithText(ShadButton, '删除'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(repo.destroyedKeys, isEmpty);
      expect(repo.copiedKeys, isEmpty);
    },
  );
}

class _FakeEmoteTextListRepository extends EmoteTextRepository {
  final copiedKeys = <int>[];
  final destroyedKeys = <int>[];

  @override
  Future<int> copyEmoteText(int key) async {
    copiedKeys.add(key);
    return key + 1;
  }

  @override
  Future<int> countEmoteTexts({EmoteTextFilter? filter}) async => 1;

  @override
  Future<void> destroyEmoteText(int key) async {
    destroyedKeys.add(key);
  }

  @override
  Future<List<BriefEmoteTextEntity>> getBriefEmoteTexts({
    int page = 1,
    EmoteTextFilter? filter,
  }) async => const [BriefEmoteTextEntity(id: 1, name: 'WAVE', emoteId: 3)];
}
