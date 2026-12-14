import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/shared/ui/common/foxy_markdown.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AgentAssistantReply extends StatefulWidget {
  final String text;
  final bool canCopy;
  final void Function(String url, String title)? onLinkTap;

  const AgentAssistantReply({
    super.key,
    required this.text,
    required this.canCopy,
    this.onLinkTap,
  });

  @override
  State<AgentAssistantReply> createState() => _AgentAssistantReplyState();
}

class AgentStepDisclosure extends StatefulWidget {
  final Object storageId;
  final Widget title;
  final List<Widget> children;
  final double? maxHeight;
  final bool nested;

  const AgentStepDisclosure({
    required super.key,
    required this.storageId,
    required this.title,
    required this.children,
    this.maxHeight,
    this.nested = false,
  });

  @override
  State<AgentStepDisclosure> createState() => _AgentStepDisclosureState();
}

class AgentStepShimmer extends StatefulWidget {
  final FoxyColorScheme colors;
  final Widget child;

  const AgentStepShimmer({
    super.key,
    required this.colors,
    required this.child,
  });

  @override
  State<AgentStepShimmer> createState() => _AgentStepShimmerState();
}

class _AgentAssistantReplyState extends State<AgentAssistantReply> {
  var _hovered = false;
  var _copied = false;
  Timer? _copyFeedback;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final visible = _hovered || _copied;
    final label = _copied ? '已复制' : '复制回复';
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(top: 4, bottom: widget.canCopy ? 4 : 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FoxyMarkdown(widget.text, onLinkTap: widget.onLinkTap),
            if (widget.canCopy)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AnimatedOpacity(
                    opacity: visible ? 1 : 0,
                    duration: const Duration(milliseconds: 140),
                    child: IgnorePointer(
                      ignoring: !visible,
                      child: ShadTooltip(
                        builder: (_) => Text(label),
                        child: ShadButton.ghost(
                          width: FoxyTheme.buttonSizeSm,
                          height: FoxyTheme.buttonSizeSm,
                          padding: EdgeInsets.zero,
                          foregroundColor: colors.mutedForeground,
                          hoverBackgroundColor: colors.foreground.withValues(
                            alpha: 0.06,
                          ),
                          onPressed: _copy,
                          child: Icon(
                            _copied ? LucideIcons.check : LucideIcons.copy,
                            size: FoxyTheme.iconSizeSm,
                            semanticLabel: label,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _copyFeedback?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    try {
      await Clipboard.setData(ClipboardData(text: widget.text));
    } on PlatformException {
      if (mounted) DialogUtil.instance.error('复制回复失败');
      return;
    }
    if (!mounted) return;
    _copyFeedback?.cancel();
    setState(() => _copied = true);
    _copyFeedback = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() => _hovered = value);
  }
}

class _AgentStepDisclosureState extends State<AgentStepDisclosure> {
  var _expanded = false;
  var _hovered = false;
  ScrollController? _contentScrollController;

  _AgentStepStorageId get _storageIdentifier =>
      _AgentStepStorageId(widget.storageId);

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final header = _buildHeader(colors);
    final body = _buildAnimatedBody();
    final column = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        if (widget.maxHeight != null) Flexible(child: body) else body,
      ],
    );

    final maxHeight = widget.maxHeight;
    if (maxHeight == null) return column;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: column,
    );
  }

  @override
  void dispose() {
    _contentScrollController?.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _expanded =
        PageStorage.maybeOf(context)
            ?.readState(context, identifier: _storageIdentifier) ==
        true;
  }

  Widget _buildAnimatedBody() {
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: widget.children,
    );
    final Widget bodyChild;
    if (widget.nested) {
      bodyChild = Padding(
        padding: const EdgeInsets.only(top: 2, bottom: 6),
        child: content,
      );
    } else if (widget.maxHeight != null) {
      final controller = _contentScrollController ??= ScrollController(
        keepScrollOffset: false,
      );
      bodyChild = Scrollbar(
        controller: controller,
        child: SingleChildScrollView(
          primary: false,
          controller: controller,
          padding: const EdgeInsets.only(top: 2, bottom: 6),
          child: content,
        ),
      );
    } else {
      bodyChild = Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 6),
        child: content,
      );
    }

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: _expanded ? 1 : 0, end: _expanded ? 1 : 0),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      builder: (context, factor, child) => factor == 0
          ? const SizedBox.shrink()
          : ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: factor,
                child: child,
              ),
            ),
      child: bodyChild,
    );
  }

  Widget _buildHeader(FoxyColorScheme colors) {
    final hoverColor = colors.foreground.withValues(alpha: 0.05);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggle,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          padding: widget.nested
              ? const EdgeInsets.symmetric(horizontal: 6, vertical: 5)
              : const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: _hovered ? hoverColor : hoverColor.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(FoxyTheme.radiusSm),
          ),
          child: Row(
            spacing: FoxyTheme.spacingXs,
            children: [
              Flexible(child: widget.title),
              AnimatedRotation(
                turns: _expanded ? 0.25 : 0,
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                child: Icon(
                  LucideIcons.chevronRight,
                  size: FoxyTheme.iconSizeSm,
                  color: colors.mutedForeground.withValues(alpha: 0.75),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _setHovered(bool value) {
    if (_hovered == value) return;
    setState(() => _hovered = value);
  }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    PageStorage.maybeOf(context)
        ?.writeState(context, _expanded, identifier: _storageIdentifier);
  }
}

class _AgentStepShimmerState extends State<AgentStepShimmer>
    with SingleTickerProviderStateMixin {
  late final _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    final colors = widget.colors;
    return AnimatedBuilder(
      animation: _animation,
      child: widget.child,
      builder: (context, child) {
        final offset = _animation.value * 4 - 2;
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment(offset - 1, 0),
            end: Alignment(offset + 1, 0),
            colors: [
              colors.mutedForeground,
              colors.foreground,
              colors.mutedForeground,
            ],
          ).createShader(bounds),
          child: child,
        );
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _animation.stop();
    } else if (!_animation.isAnimating) {
      unawaited(_animation.repeat());
    }
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }
}

final class _AgentStepStorageId {
  final Object key;

  const _AgentStepStorageId(this.key);

  @override
  int get hashCode => Object.hash(_AgentStepStorageId, key);

  @override
  bool operator ==(Object other) =>
      other is _AgentStepStorageId && other.key == key;
}
