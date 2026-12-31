import 'package:foxy/app/catalog/reference_graph.dart';
import 'package:foxy/app/catalog/table_display_names.dart';
import 'package:foxy/app/router/route_resolver.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/feature/game_data/semantics/game_data_field_semantics.dart';
import 'package:foxy/shared/platform/system_font_service.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy/shared/ui/form/foxy_field_help_resolver.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:get_it/get_it.dart';

abstract final class SharedDi {
  static void register(GetIt getIt) {
    getIt.registerSingleton(FoxyStateViewModel());
    getIt.registerSingleton(RouterFacade());
    getIt.registerLazySingleton(() => const RouteResolver());
    getIt.registerLazySingleton(
      () => ReferenceGraph.fromSemantics(GameDataFieldSemantics.values),
    );
    getIt.registerLazySingleton(
      () => const FoxyFieldHelpResolver(
        semantics: GameDataFieldSemantics.values,
        tableLabelOf: TableDisplayNames.messageOf,
      ),
    );
    getIt.registerSingleton(EventBus());
    getIt.registerSingleton(LocaleQuerySettings());
    getIt.registerLazySingleton(() => ConfigUtil());
    getIt.registerLazySingleton(() => SystemFontService());
    getIt.registerLazySingleton(() => const DatabaseTransaction());
    getIt.registerLazySingleton(() => ActivityLogRepository());
    getIt.registerLazySingleton(
      () => ActivityLogService(
        getIt.get<ActivityLogRepository>(),
        getIt.get<EventBus>(),
      ),
    );
    // Activity log persistence aspect: subscribes EntityWrittenEvent once
    // the bus exists; generated VMs fire the event after writes.
    getIt.registerSingleton(
      ActivityLogListener(
        getIt.get<EventBus>(),
        () => getIt.get<ActivityLogService>(),
      )..start(),
    );
    getIt.registerLazySingleton(
      () => ApplyDatabaseLocaleChangesUseCase(
        transaction: getIt.get<DatabaseTransaction>(),
        eventBus: getIt.get<EventBus>(),
        resolveMessage: FoxyTexts.chinese.resolve,
      ),
    );
  }
}
