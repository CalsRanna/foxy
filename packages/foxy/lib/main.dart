import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:foxy/app/di/di.dart';
import 'package:foxy/app/foxy_app.dart';
import 'package:foxy/shared/platform/update_swapper.dart';
import 'package:foxy/shared/platform/window_initializer.dart';
import 'package:foxy/shared/state/foxy_state_view_model.dart';
import 'package:foxy_core/foxy_core.dart';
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
  final appState = GetIt.instance.get<FoxyStateViewModel>();
  final config = GetIt.instance.get<ConfigUtil>();
  await appState.language.loadInstalled(config);
  await appState.loadPreferences(config);
  await WindowInitializer.ensureInitialized();
  runApp(FoxyApp());
  await WindowInitializer.showWhenReady();
}
