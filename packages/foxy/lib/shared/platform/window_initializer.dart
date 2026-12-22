import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxy/shared/platform/foxy_build.dart';
import 'package:foxy/shared/platform/shared_preferences_util.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:window_manager/window_manager.dart';

class WindowInitializer with WindowListener {
  static const _defaultWidth = 1296.0;
  static const _defaultHeight = 783.0;
  static const _firstFrameTimeout = Duration(milliseconds: 500);

  static WindowInitializer? _instance;

  WindowInitializer._();

  @override
  void onWindowResize() async {
    final size = await windowManager.getSize();
    await _saveWindowSize(size);
  }

  Future<Size> _getSavedWindowSize() async {
    final instance = SharedPreferencesUtil.instance;
    final width = await instance.getWindowWidth();
    final height = await instance.getWindowHeight();
    return Size(width, height);
  }

  Future<void> _initialize() async {
    await windowManager.ensureInitialized();

    final savedSize = await _getSavedWindowSize();
    LoggerUtil.instance.d(savedSize);
    final options = WindowOptions(
      // Native desktop window chrome requires transparent surface before first frame.
      // ignore: foxy_lint/use_foxy_color
      backgroundColor: Colors.transparent,
      center: true,
      minimumSize: const Size(_defaultWidth, _defaultHeight),
      size: savedSize,
      title: FoxyBuild.isNightly ? 'Foxy Nightly' : null,
      titleBarStyle: TitleBarStyle.hidden,
      windowButtonVisibility: false,
    );

    await windowManager.waitUntilReadyToShow(options);
  }

  Future<void> _saveWindowSize(Size size) async {
    final instance = SharedPreferencesUtil.instance;
    await instance.setWindowWidth(size.width);
    await instance.setWindowHeight(size.height);
  }

  Future<void> _showWhenReady() async {
    final firstFrame = Completer<void>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!firstFrame.isCompleted) firstFrame.complete();
    });
    await firstFrame.future.timeout(_firstFrameTimeout, onTimeout: () {});

    await windowManager.show();
    await windowManager.focus();
    windowManager.addListener(this);
  }

  static Future<void> ensureInitialized() async {
    if (kIsWeb) return;
    if (Platform.isAndroid || Platform.isFuchsia || Platform.isIOS) return;

    _instance = WindowInitializer._();
    await _instance!._initialize();
  }

  static Future<void> opaque() async {
    if (kIsWeb) return;
    if (Platform.isAndroid || Platform.isFuchsia || Platform.isIOS) return;
    await windowManager.setOpacity(1);
  }

  static Future<void> showWhenReady() async {
    if (kIsWeb) return;
    if (Platform.isAndroid || Platform.isFuchsia || Platform.isIOS) return;
    await _instance?._showWhenReady();
  }
}
