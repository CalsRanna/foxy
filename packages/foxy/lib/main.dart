import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:foxy/di.dart';
import 'package:foxy/foxy_app.dart';
import 'package:foxy/infrastructure/config/config_util.dart';
import 'package:foxy/infrastructure/logging/logger_util.dart';
import 'package:foxy/infrastructure/update/update_swapper.dart';
import 'package:foxy/infrastructure/window/window_initializer.dart';
import 'package:foxy/view_model/foxy_state_view_model.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LoggerUtil.instance.openErrorLog(LoggerUtil.defaultErrorLogPath);
  final presentFlutterError = FlutterError.onError;
  FlutterError.onError = (details) {
    presentFlutterError?.call(details);
    LoggerUtil.instance.e(
      'Uncaught Flutter error',
      error: details.exception,
      stackTrace: details.stack,
    );
  };
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    LoggerUtil.instance.e(
      'Uncaught platform error',
      error: error,
      stackTrace: stackTrace,
    );
    return true;
  };
  DI.ensureInitialized();
  SignalsObserver.instance = null;
  UpdateSwapper.cleanupStaleTemp();
  await GetIt.instance.get<FoxyStateViewModel>().loadPreferences(
    GetIt.instance.get<ConfigUtil>(),
  );
  await WindowInitializer.ensureInitialized();
  runApp(FoxyApp());
  await WindowInitializer.showWhenReady();
}
