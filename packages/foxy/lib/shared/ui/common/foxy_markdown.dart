import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart';
import 'package:foxy_ui/foxy_ui.dart';
import 'package:gpt_markdown/custom_widgets/code_field.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:hugeicons_stroke_font/hugeicons_stroke_font.dart';

/// Renders themed Markdown content with selectable text and copyable code
/// blocks.
class FoxyMarkdown extends StatelessWidget {
  static final _fencedCodeBlock = RegExp(
    r'(```[\s\S]*?```|~~~[\s\S]*?~~~)',
    multiLine: true,
  );
  static final _backtickWrappedFoxyLink = RegExp(
    r'(`{1,2})\s*(\[[^\]]+\]\(foxy://[^)\s]+\))\s*\1',
  );

  final String text;
  final bool muted;
  final void Function(String url, String title)? onLinkTap;

  const FoxyMarkdown(
    this.text, {
    super.key,
    this.muted = false,
    this.onLinkTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final foreground = muted ? colors.mutedForeground : colors.foreground;
    final body = TextStyle(
      fontSize: muted ? FoxyTheme.fontSizeSmall : FoxyTheme.fontSizeBody,
      // Markdown body keeps a relaxed 1.6 leading instead of the standard 1.5.
      // ignore: foxy_lint/use_foxy_line_height
      height: muted ? FoxyTheme.lineHeightBody : 1.6,
      color: foreground,
    );
    final heading = body.copyWith(
      height: FoxyTheme.lineHeightCompact,
      fontWeight: FoxyTheme.fontWeightSemibold,
    );

    return GptMarkdownTheme(
      gptThemeData: GptMarkdownThemeData(
        brightness: theme.brightness,
        // Markdown headings keep a dedicated h1-h3 typographic scale.
        // ignore: foxy_lint/use_foxy_font_size
        h1: heading.copyWith(fontSize: muted ? FoxyTheme.fontSizeBody : 22),
        // ignore: foxy_lint/use_foxy_font_size
        h2: heading.copyWith(fontSize: muted ? FoxyTheme.fontSizeBody : 18),
        // ignore: foxy_lint/use_foxy_font_size
        h3: heading.copyWith(fontSize: muted ? FoxyTheme.fontSizeSmall : 16),
        h4: heading.copyWith(
          fontSize: muted ? FoxyTheme.fontSizeSmall : FoxyTheme.fontSizeBody,
        ),
        h5: heading,
        h6: heading,
        autoAddDividerLineAfterH1: false,
        hrLineColor: colors.border,
        hrLinePadding: const EdgeInsets.symmetric(
          vertical: FoxyTheme.spacingXs,
        ),
        linkColor: colors.primary,
        linkHoverColor: colors.primary.withValues(alpha: FoxyTheme.alphaStrong),
        styleSheet: GptMarkdownStyleSheet(
          blockSpacing: FoxyTheme.spacingSm,
          heading: const HeadingStyle(
            padding: EdgeInsets.symmetric(vertical: FoxyTheme.spacingXs),
          ),
          // Avoid TextDecoration.underline because mixed CJK + ASCII runs paint
          // underlines at mismatched font baselines on desktop platforms.
          link: const LinkStyle(
            decoration: TextDecoration.none,
            fontWeight: FoxyTheme.fontWeightMedium,
          ),
          inlineCode: InlineCodeStyle(
            color: foreground,
            backgroundColor: colors.muted,
            borderWidth: 0,
            borderRadius: const Radius.circular(FoxyTheme.radiusSm),
            padding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingXs,
            ),
          ),
          table: TableStyle(
            overflow: TableOverflow.wrap,
            columnWidth: const FlexColumnWidth(),
            borderColor: colors.border,
            borderRadius: theme.radius.topLeft,
            cellPadding: const EdgeInsets.symmetric(
              horizontal: FoxyTheme.spacingMd,
              vertical: FoxyTheme.spacingSm,
            ),
            headerBackground: colors.muted,
            headerTextStyle: body.copyWith(
              fontWeight: FoxyTheme.fontWeightSemibold,
            ),
          ),
          blockQuote: BlockQuoteStyle(
            barWidth: 2,
            barColor: colors.border,
            padding: const EdgeInsets.only(left: FoxyTheme.spacingMd),
            margin: EdgeInsets.zero,
            textStyle: body.copyWith(color: colors.mutedForeground),
          ),
          list: ListStyle(
            bulletColor: foreground,
            markerTextStyle: body,
            indent: FoxyTheme.spacingXs,
            gapAfterMarker: FoxyTheme.spacingSm,
          ),
        ),
      ),
      child: SelectionArea(
        child: GptMarkdown(
          normalizeFoxyLinks(text),
          style: body,
          onLinkTap: onLinkTap,
          codeBuilder: (_, language, code, _) => _FoxyMarkdownCodeBlock(
            language: language,
            code: code,
            color: foreground,
          ),
        ),
      ),
    );
  }

  /// Unwraps `foxy://` Markdown links that an LLM accidentally wrapped in
  /// inline code backticks, while preserving fenced code blocks verbatim.
  static String normalizeFoxyLinks(String source) {
    if (!source.contains('foxy://') || !source.contains('`')) return source;
    final buffer = StringBuffer();
    var cursor = 0;
    for (final match in _fencedCodeBlock.allMatches(source)) {
      if (match.start > cursor) {
        buffer.write(
          _unwrapInlineFoxyLinks(source.substring(cursor, match.start)),
        );
      }
      buffer.write(match.group(0));
      cursor = match.end;
    }
    if (cursor < source.length) {
      buffer.write(_unwrapInlineFoxyLinks(source.substring(cursor)));
    }
    return buffer.toString();
  }

  static String _unwrapInlineFoxyLinks(String segment) => segment
      .replaceAllMapped(_backtickWrappedFoxyLink, (match) => match.group(2)!);
}

class _FoxyMarkdownCodeBlock extends StatefulWidget {
  final String language;
  final String code;
  final Color color;

  const _FoxyMarkdownCodeBlock({
    required this.language,
    required this.code,
    required this.color,
  });

  @override
  State<_FoxyMarkdownCodeBlock> createState() => _FoxyMarkdownCodeBlockState();
}

class _FoxyMarkdownCodeBlockState extends State<_FoxyMarkdownCodeBlock> {
  String? _copiedCode;
  Timer? _copyFeedback;

  @override
  Widget build(BuildContext context) {
    final theme = FoxyTheme.of(context);
    final colors = theme.colors;
    final copied = _copiedCode == widget.code;
    final copyLabel = copied
        ? context.t.common.copied
        : context.t.shared.markdown.copyCode;
    final language = widget.language.trim();

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.muted,
        border: Border.all(color: colors.border),
        borderRadius: theme.radius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(
              FoxyTheme.spacingMd,
              FoxyTheme.spacingXs,
              FoxyTheme.spacingXs,
              FoxyTheme.spacingXs,
            ),
            decoration: BoxDecoration(
              color: colors.accent.withValues(alpha: FoxyTheme.alphaStrong),
              border: Border(bottom: BorderSide(color: colors.border)),
            ),
            child: Row(
              spacing: FoxyTheme.spacingSm,
              children: [
                Expanded(
                  child: Text(
                    language.isEmpty
                        ? context.t.shared.markdown.code
                        : language,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: FoxyTheme.fontSizeSmall,
                      color: colors.mutedForeground,
                    ),
                  ),
                ),
                FoxyIconButton.ghost(
                  icon: copied
                      ? HugeIcons.strokeRoundedTick01
                      : HugeIcons.strokeRoundedCopy01,
                  size: FoxyIconButtonSize.sm,
                  semanticLabel: copyLabel,
                  foregroundColor: colors.mutedForeground,
                  onPressed: _copyCode,
                ),
              ],
            ),
          ),
          CodeField(
            name: language,
            codes: widget.code,
            scalesItsOwnText: true,
            style: CodeBlockStyle(
              backgroundColor: FoxyTheme.transparent,
              borderRadius: Radius.zero,
              padding: const EdgeInsets.all(FoxyTheme.spacingMd),
              fontSize: FoxyTheme.fontSizeSmall,
              textColor: widget.color,
              showLanguageLabel: false,
              showCopyButton: false,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _copyFeedback?.cancel();
    super.dispose();
  }

  Future<void> _copyCode() async {
    final code = widget.code;
    try {
      await Clipboard.setData(ClipboardData(text: code));
    } on PlatformException {
      if (mounted) {
        DialogUtil.instance.errorMessage(
          FoxyTexts.msg.shared.markdown.couldNotCopyTheCode,
        );
      }
      return;
    }
    if (!mounted) return;
    _copyFeedback?.cancel();
    setState(() => _copiedCode = code);
    _copyFeedback = Timer(const Duration(seconds: 2), () {
      setState(() => _copiedCode = null);
    });
  }
}
