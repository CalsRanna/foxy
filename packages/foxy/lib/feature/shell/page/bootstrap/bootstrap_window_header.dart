import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxy/shared/ui/common/window_button.dart';
import 'package:window_manager/window_manager.dart';

class BootstrapWindowHeader extends StatelessWidget {
  const BootstrapWindowHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onPanStart: (_) => windowManager.startDragging(),
      onDoubleTap: _toggleMaximize,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        width: double.infinity,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [WindowButton()],
        ),
      ),
    );
  }

  Future<void> _toggleMaximize() async {
    if (kIsWeb || Platform.isAndroid || Platform.isIOS) return;
    if (await windowManager.isMaximized()) {
      await windowManager.unmaximize();
    } else {
      await windowManager.maximize();
    }
  }
}
