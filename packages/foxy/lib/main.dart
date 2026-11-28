import 'package:flutter/material.dart';
import 'package:foxy/di.dart';
import 'package:foxy/foxy_app.dart';
import 'package:foxy/infrastructure/config/config_util.dart';
import 'package:foxy/infrastructure/update/update_swapper.dart';
import 'package:foxy/infrastructure/window/window_initializer.dart';
import 'package:foxy/view_model/foxy_state_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WindowInitializer.ensureInitialized();
  DI.ensureInitialized();
  SignalsObserver.instance = null;
  UpdateSwapper.cleanupStaleTemp();
  await GetIt.instance.get<FoxyStateViewModel>().loadPreferences(
    GetIt.instance.get<ConfigUtil>(),
  );
  runApp(FoxyApp());
}
