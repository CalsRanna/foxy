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
  var _focused = false;
  var _copied = false;
  Timer? _copyFeedback;

  @override
  Widget build(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final visible = _hovered || _focused || _copied;
    final label = _copied ? '已复制' : '复制回复';
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(
          top: FoxyTheme.spacingXs,
          bottom: widget.canCopy ? FoxyTheme.spacingXs : FoxyTheme.spacingMd,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FoxyMarkdown(widget.text, onLinkTap: widget.onLinkTap),
            if (widget.canCopy)
              Padding(
                padding: const EdgeInsets.only(top: FoxyTheme.spacingXs),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AnimatedOpacity(
                    opacity: visible ? 1 : 0,
                    duration: FoxyTheme.motionFast,
                    child: IgnorePointer(
                      ignoring: !visible,
                      child: Focus(
                        canRequestFocus: false,
                        onFocusChange: (focused) {
                          if (_focused != focused) {
                            setState(() => _focused = focused);
                          }
                        },
                        child: FoxyIconButton.ghost(
                          icon: _copied ? LucideIcons.check : LucideIcons.copy,
                          size: FoxyIconButtonSize.sm,
                          tooltip: label,
                          foregroundColor: colors.mutedForeground,
                          onPressed: _copy,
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
        padding: const EdgeInsets.only(
          top: FoxyTheme.spacingXs,
          bottom: FoxyTheme.spacingSm,
        ),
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
          padding: const EdgeInsets.only(
            top: FoxyTheme.spacingXs,
            bottom: FoxyTheme.spacingSm,
          ),
          child: content,
        ),
      );
    } else {
      bodyChild = Padding(
        padding: const EdgeInsets.only(
          top: FoxyTheme.spacingXs,
          bottom: FoxyTheme.spacingSm,
        ),
        child: content,
      );
    }

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: _expanded ? 1 : 0, end: _expanded ? 1 : 0),
      duration: FoxyTheme.motionNormal,
      curve: FoxyTheme.motionCurve,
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
    final hoverColor = colors.accent;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggle,
        child: AnimatedContainer(
          duration: FoxyTheme.motionFast,
          padding: const EdgeInsets.symmetric(
            horizontal: FoxyTheme.spacingSm,
            vertical: FoxyTheme.spacingXs,
          ),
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
                duration: FoxyTheme.motionNormal,
                curve: FoxyTheme.motionCurve,
                child: Icon(
                  LucideIcons.chevronRight,
                  size: FoxyTheme.iconSizeSm,
                  color: colors.mutedForeground.withValues(
                    alpha: FoxyTheme.alphaStrong,
                  ),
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
  // Continuous shimmer loop period; transitions use FoxyTheme.motion* tokens.
  static const _shimmerPeriod = Duration(milliseconds: 1500);

  late final _animation = AnimationController(
    vsync: this,
    duration: _shimmerPeriod,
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
