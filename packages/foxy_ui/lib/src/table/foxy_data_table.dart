import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:foxy_ui/src/layout/foxy_loading_indicator.dart';
import 'package:foxy_ui/src/theme/foxy_color_scheme.dart';
import 'package:foxy_ui/src/theme/foxy_theme.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// A typed column-declaration table built directly on shadcn's [ShadTable].
///
/// Each column is one [FoxyTableColumn] carrying its own label, width
/// (fixed or flex ratio) and cell builder — replacing the three
/// index-aligned callbacks (`header` / `columnSpanExtent` / `builder`) of
/// the raw table. The LayoutBuilder and remaining-width computation live
/// here, once, so call sites declare only the columns.
///
/// Row-interaction callbacks receive the typed row instead of an index.
/// Styling and behavior match the previous FoxyShadTable usage exactly
/// (fixed header, right-click position, double-tap detection,
/// queryVersion scroll-to-top, loading / empty state). This component is
/// now the sole table entry point; FoxyShadTable was removed.
class FoxyDataTable<T> extends StatefulWidget {
  /// Column declarations, in display order.
  final List<FoxyTableColumn<T>> columns;

  /// Data rows of the current page.
  final List<T> rows;

  /// Row tap (data rows only, header excluded).
  final void Function(T row)? onRowTap;

  /// Row double-tap (data rows only).
  final void Function(T row)? onRowDoubleTap;

  /// Row right-press with its global position, for context menus.
  final void Function(T row, TapDownDetails details)?
  onRowSecondaryTapDownWithDetails;

  /// Row key selector for the selected-row highlight: when [selectedKey]
  /// equals the key of a row, that row is highlighted.
  final Object? Function(T row)? keyOf;

  /// Currently selected key (compare with [keyOf]); null disables the
  /// highlight.
  final Object? selectedKey;

  /// Whether the height adapts to the row count (embedded detail-page
  /// tables); disables vertical scrolling.
  final bool shrinkWrap;

  /// Fixed header row count (1 = sticky header).
  final int? pinnedRowCount;

  /// Whether a loading state is shown (header + spinner instead of rows).
  final bool loading;

  /// Pagination browse baseline: when it changes, the table scrolls back
  /// to the first row (page turn / search / reset).
  final int? queryVersion;

  /// External vertical scroll controller; when provided, the caller owns
  /// its lifecycle (this widget never disposes it).
  final ScrollController? verticalScrollController;

  /// Message shown when [rows] is empty and [loading] is false.
  final String emptyText;

  const FoxyDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.onRowTap,
    this.onRowDoubleTap,
    this.onRowSecondaryTapDownWithDetails,
    this.keyOf,
    this.selectedKey,
    this.shrinkWrap = false,
    this.pinnedRowCount,
    this.loading = false,
    this.queryVersion,
    this.verticalScrollController,
    this.emptyText = '暂无数据',
  });

  @override
  State<FoxyDataTable<T>> createState() => _FoxyDataTableState<T>();
}

/// One column of [FoxyDataTable]: a fixed-pixel column or a flex column
/// that shares the remaining width by ratio.
///
/// Every column carries its own label, width and cell builder, so column
/// order, header text and row rendering stay in one place.
class FoxyTableColumn<T> {
  /// Header label (rendered via [ShadTableCell.header] unless [headerCell]
  /// overrides it).
  final String label;

  /// Fixed pixel width; null for a flex column ([flex] shares the leftover).
  final double? width;

  /// Ratio of the remaining width for flex columns. Ratios are normalized
  /// against the sum of all flex ratios, so `flex: 3` and `flex: 7` split
  /// the leftover 3:7 without manual math.
  final double flex;

  /// Cell builder for every data row.
  final Widget Function(BuildContext context, T row) cell;

  /// Optional header override (rendered instead of the default label text).
  final ShadTableCell Function(BuildContext context)? headerCell;

  /// Optional cell padding override (e.g. tighter padding for selection columns).
  final EdgeInsetsGeometry? cellPadding;

  /// Optional cell alignment override.
  final AlignmentGeometry? cellAlignment;

  // The field is `double?` while the fixed constructor takes a required
  // non-null `double`, so `this.width` cannot be an initializing formal.
  const FoxyTableColumn.fixed({
    required this.label,
    required double width,
    required this.cell,
    this.headerCell,
    this.cellPadding,
    this.cellAlignment,
  }) : width = width, // ignore: prefer_initializing_formals
       flex = 0;

  const FoxyTableColumn.flex({
    required this.label,
    this.flex = 1,
    required this.cell,
    this.headerCell,
    this.cellPadding,
    this.cellAlignment,
  }) : width = null;

  /// Compact selection column (radio / checkbox) without a header label.
  const FoxyTableColumn.selection({
    required this.cell,
    double width = 56,
    this.headerCell,
  }) : label = '',
       width = width, // ignore: prefer_initializing_formals
       flex = 0,
       cellPadding = const EdgeInsets.symmetric(
         horizontal: FoxyTheme.spacingMd,
       ),
       cellAlignment = Alignment.center;
}

class _FoxyDataTableState<T> extends State<FoxyDataTable<T>>
    with SingleTickerProviderStateMixin {
  static const _doubleTapTimeout = Duration(milliseconds: 300);

  /// Compact desktop row height balancing scan density and icon room.
  static const _rowHeight = 42.0;

  // Double-tap detection state.
  int? _lastTappedRow;
  Timer? _doubleTapTimer;

  // Row-hover highlight animation state: opacity of the outgoing row fades
  // from [_hoverFromStart] to 0 while the incoming [_hoveredRow] fades from
  // [_hoverToStart] to 1.
  //
  // Hover changes never call setState or rebuild ShadTable / TableSpan; cell
  // backgrounds listen directly to [_hoverListenable] so crossing rows keeps
  // TableSpan mouse-tracker annotations and cell tooltips/buttons stable.
  int? _hoveredRow;
  int? _hoverFromRow;
  double _hoverFromStart = 0;
  double _hoverToStart = 0;
  late final AnimationController _hoverController;
  late final Animation<double> _hoverProgress;
  final ValueNotifier<int> _hoverTick = ValueNotifier<int>(0);
  late final Listenable _hoverListenable = Listenable.merge([
    _hoverController,
    _hoverTick,
  ]);

  // Right-click position capture.
  Offset? _lastSecondaryTapPosition;

  /// Vertical scroll controller: reused when provided externally, created
  /// internally otherwise; used to return to the first row on queryVersion
  /// changes.
  late final ScrollController _verticalScrollController =
      widget.verticalScrollController ?? ScrollController();

  @override
  Widget build(BuildContext context) {
    final columns = widget.columns;
    // Fixed-width sum and flex-ratio sum, computed once per build.
    var fixedTotal = 0.0;
    var flexTotal = 0.0;
    for (final column in columns) {
      final width = column.width;
      if (width != null) {
        fixedTotal += width;
      } else {
        flexTotal += column.flex;
      }
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // Subtract the 2px outer border so fixed/flex columns fit without horizontal overflow.
        final innerWidth = max(0.0, constraints.maxWidth - 2);
        final remaining = max(0.0, innerWidth - fixedTotal);
        final rows = widget.rows;

        final colorScheme = FoxyTheme.colorsOf(context);
        final headerTextStyle = TextStyle(
          color: colorScheme.mutedForeground,
          fontSize: FoxyTheme.fontSizeSmall,
          fontWeight: FoxyTheme.fontWeightSemibold,
        );

        final hasRowTap =
            widget.onRowTap != null || widget.onRowDoubleTap != null;
        final gestureSettings = MediaQuery.maybeGestureSettingsOf(context);
        final tableTheme = ShadTheme.of(context).tableTheme;
        final defaultCellPadding =
            tableTheme.cellPadding ??
            const EdgeInsets.symmetric(horizontal: FoxyTheme.spacingLg);
        final defaultCellAlignment =
            tableTheme.cellAlignment ?? AlignmentDirectional.centerStart;
        final keyOf = widget.keyOf;
        final selectedKey = widget.selectedKey;

        Widget table = ShadTable(
          builder: (context, vicinity) {
            final row = vicinity.row;
            if (row < 0 || row >= rows.length) {
              return const ShadTableCell(height: _rowHeight, child: SizedBox());
            }
            final column = columns[vicinity.column];
            final tableRow = row + 1; // header occupies row 0
            final isSelected =
                keyOf != null &&
                selectedKey != null &&
                keyOf(rows[row]) == selectedKey;
            return ShadTableCell(
              height: _rowHeight,
              padding: EdgeInsets.zero,
              alignment: Alignment.center,
              child: _FoxyHoverCellBackground(
                listenable: _hoverListenable,
                colorBuilder: () => _rowBackgroundColor(
                  tableRow: tableRow,
                  isSelected: isSelected,
                  colorScheme: colorScheme,
                ),
                padding: column.cellPadding ?? defaultCellPadding,
                alignment: column.cellAlignment ?? defaultCellAlignment,
                child: DefaultTextStyle.merge(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  child: column.cell(context, rows[row]),
                ),
              ),
            );
          },
          columnCount: columns.length,
          rowCount: rows.length,
          rowBuilder: (index) => _buildRowSpan(
            index: index,
            dataRowCount: rows.length,
            colorScheme: colorScheme,
            hasRowTap: hasRowTap,
            gestureSettings: gestureSettings,
          ),
          header: (context, column) {
            final headerCell = columns[column].headerCell;
            if (headerCell != null) return headerCell(context);
            return ShadTableCell.header(
              height: _rowHeight,
              style: headerTextStyle,
              child: MouseRegion(
                cursor: SystemMouseCursors.basic,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: columns[column].label.isEmpty
                      ? const SizedBox()
                      : Text(
                          columns[column].label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                ),
              ),
            );
          },
          columnSpanExtent: (column) {
            final width = columns[column].width;
            if (width != null) return FixedTableSpanExtent(width);
            final share = flexTotal == 0
                ? remaining
                : remaining * columns[column].flex / flexTotal;
            return FixedTableSpanExtent(max(120.0, share));
          },
          pinnedRowCount: widget.pinnedRowCount,
          verticalScrollController: _verticalScrollController,
          verticalScrollPhysics: widget.shrinkWrap
              ? const NeverScrollableScrollPhysics()
              : null,
        );

        Widget wrapFrame(Widget child) {
          return Container(
            decoration: BoxDecoration(
              color: colorScheme.card,
              borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
              border: Border.all(color: colorScheme.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: child,
          );
        }

        if (rows.isEmpty) {
          final status = Center(
            child: widget.loading
                ? const FoxyLoadingIndicator(size: 20, strokeWidth: 2)
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: FoxyTheme.spacingSm,
                    children: [
                      Icon(
                        LucideIcons.inbox,
                        size: FoxyTheme.iconSizeMd,
                        color: colorScheme.mutedForeground.withValues(
                          alpha: FoxyTheme.alphaStrong,
                        ),
                      ),
                      Text(
                        widget.emptyText,
                        style: TextStyle(
                          color: colorScheme.mutedForeground,
                          fontSize: FoxyTheme.fontSizeBody,
                        ),
                      ),
                    ],
                  ),
          );
          if (!widget.shrinkWrap && constraints.hasBoundedHeight) {
            return wrapFrame(
              Column(
                children: [
                  SizedBox(height: _rowHeight, child: table),
                  Expanded(child: status),
                ],
              ),
            );
          }
          return wrapFrame(
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: _rowHeight, child: table),
                SizedBox(height: _rowHeight * 2, child: status),
              ],
            ),
          );
        }

        // Use a Listener to capture right-click positions.
        if (widget.onRowSecondaryTapDownWithDetails != null) {
          table = Listener(onPointerDown: _handlePointerDown, child: table);
        }

        // Wrap in a SizedBox under shrinkWrap: header (1) + data rows.
        if (widget.shrinkWrap) {
          table = SizedBox(
            height: (rows.length + 1) * _rowHeight,
            child: table,
          );
        }

        if (widget.loading) {
          return wrapFrame(
            Stack(
              children: [
                ExcludeFocus(child: AbsorbPointer(child: table)),
                Positioned.fill(
                  top: _rowHeight,
                  child: ColoredBox(
                    color: colorScheme.card.withValues(
                      alpha: FoxyTheme.alphaStrong,
                    ),
                    child: const Center(
                      child: FoxyLoadingIndicator(size: 20, strokeWidth: 2),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return wrapFrame(table);
      },
    );
  }

  @override
  void didUpdateWidget(covariant FoxyDataTable<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.queryVersion != oldWidget.queryVersion ||
        !identical(widget.rows, oldWidget.rows)) {
      _doubleTapTimer?.cancel();
      _doubleTapTimer = null;
      _lastTappedRow = null;
    }
    if (widget.loading && !oldWidget.loading && _hoveredRow != null) {
      _hoveredRow = null;
      _hoverFromRow = null;
      _hoverTick.value++;
    }
    // When the browse baseline changes (page turn/search/reset/delete
    // shrinking the page count), scroll vertically back to the first row.
    // At this moment the old TableView's ScrollPosition is still attached,
    // so jumpTo takes effect immediately; if already unmounted (no
    // position) it silently no-ops, and after remount PageStorage also
    // restores 0.
    if (widget.queryVersion != oldWidget.queryVersion &&
        _verticalScrollController.hasClients) {
      _verticalScrollController.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _doubleTapTimer?.cancel();
    _hoverController.dispose();
    _hoverTick.dispose();
    // Only release internally created controllers; externally provided ones
    // are the caller's responsibility.
    if (widget.verticalScrollController == null) {
      _verticalScrollController.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      vsync: this,
      duration: FoxyTheme.motionFast,
      value: 1,
    );
    _hoverProgress = _hoverController.drive(
      CurveTween(curve: FoxyTheme.motionCurve),
    );
  }

  TableSpan _buildRowSpan({
    required int index,
    required int dataRowCount,
    required FoxyColorScheme colorScheme,
    required bool hasRowTap,
    required DeviceGestureSettings? gestureSettings,
  }) {
    if (index == 0) {
      return TableSpan(
        backgroundDecoration: TableSpanDecoration(
          color: colorScheme.muted.withValues(alpha: FoxyTheme.alphaStrong),
          border: TableSpanBorder(
            trailing: BorderSide(color: colorScheme.border),
          ),
        ),
        extent: const FixedTableSpanExtent(_rowHeight),
      );
    }

    final dataRow = index - 1;
    final isLast = dataRow >= dataRowCount - 1;
    final hasSecondaryTap = widget.onRowSecondaryTapDownWithDetails != null;

    return TableSpan(
      foregroundDecoration: isLast
          ? null
          : TableSpanDecoration(
              border: TableSpanBorder(
                trailing: BorderSide(
                  color: colorScheme.border.withValues(
                    alpha: FoxyTheme.alphaStrong,
                  ),
                ),
              ),
            ),
      extent: const FixedTableSpanExtent(_rowHeight),
      onEnter: (_) => _handleHoveredRowChanged(index),
      onExit: (_) {
        if (!mounted) return;
        if (_hoveredRow == index) _handleHoveredRowChanged(null);
      },
      recognizerFactories: (hasRowTap || hasSecondaryTap)
          ? {
              TapGestureRecognizer:
                  GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
                    () => TapGestureRecognizer(debugOwner: this),
                    (TapGestureRecognizer instance) {
                      instance
                        ..onTap = hasRowTap ? () => _handleRowTap(index) : null
                        ..onSecondaryTapDown = hasSecondaryTap
                            ? (_) => _handleRowSecondaryTapDown(index)
                            : null
                        ..gestureSettings = gestureSettings;
                    },
                  ),
            }
          : const {},
      cursor: hasRowTap ? SystemMouseCursors.click : MouseCursor.defer,
    );
  }

  void _handleHoveredRowChanged(int? row) {
    if (!mounted || row == _hoveredRow) return;
    // The outgoing row is the one that was fully hovered, or — when the
    // pointer exits before entering the next row — the row still fading out.
    final outgoing = _hoveredRow ?? _hoverFromRow;
    // Snapshot both rows' opacities before restarting so interrupted
    // transitions continue from where they are instead of jumping.
    final fromStart = outgoing == null ? 0.0 : _hoverAlpha(outgoing);
    final toStart = row == null ? 0.0 : _hoverAlpha(row);
    _hoveredRow = row;
    _hoverFromRow = outgoing;
    _hoverFromStart = fromStart;
    _hoverToStart = toStart;
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _hoverController.value = 1;
      _hoverTick.value++;
    } else {
      _hoverController.forward(from: 0);
      _hoverTick.value++;
    }
  }

  void _handlePointerDown(PointerDownEvent event) {
    // Capture the right-click position.
    if (event.buttons == kSecondaryMouseButton) {
      _lastSecondaryTapPosition = event.position;
    }
  }

  void _handleRowSecondaryTapDown(int row) {
    // ShadTable's row includes the header; the header occupies row 0.
    final dataRow = row - 1;
    if (dataRow < 0 || dataRow >= widget.rows.length) return;
    // Combine the row index with the previously captured position.
    final position = _lastSecondaryTapPosition;
    if (position == null) return;
    widget.onRowSecondaryTapDownWithDetails?.call(
      widget.rows[dataRow],
      TapDownDetails(globalPosition: position, localPosition: position),
    );
  }

  void _handleRowTap(int row) {
    // ShadTable's row includes the header; the header occupies row 0.
    final dataRow = row - 1;
    if (dataRow < 0 || dataRow >= widget.rows.length) return;

    // Handle double-tap detection first.
    final onRowDoubleTap = widget.onRowDoubleTap;
    if (onRowDoubleTap != null) {
      if (_lastTappedRow == dataRow && _doubleTapTimer?.isActive == true) {
        // Double-tap fired.
        _doubleTapTimer?.cancel();
        _lastTappedRow = null;
        onRowDoubleTap(widget.rows[dataRow]);
        return;
      }
      // Start a new double-tap detection window.
      _lastTappedRow = dataRow;
      _doubleTapTimer?.cancel();
      _doubleTapTimer = Timer(_doubleTapTimeout, () {
        _lastTappedRow = null;
      });
    }

    // Fire the original onRowTap.
    widget.onRowTap?.call(widget.rows[dataRow]);
  }

  /// Current opacity in `[0, 1]` of the hover highlight on table [row].
  double _hoverAlpha(int row) {
    final t = _hoverProgress.value;
    if (row == _hoveredRow) {
      return _hoverToStart + (1 - _hoverToStart) * t;
    }
    if (row == _hoverFromRow) {
      return _hoverFromStart * (1 - t);
    }
    return 0;
  }

  Color _rowBackgroundColor({
    required int tableRow,
    required bool isSelected,
    required FoxyColorScheme colorScheme,
  }) {
    if (isSelected) {
      return colorScheme.primary.withValues(alpha: FoxyTheme.alphaSubtle);
    }
    final hoverOpacity = _hoverAlpha(tableRow);
    if (hoverOpacity > 0) {
      return colorScheme.accent.withValues(
        alpha: FoxyTheme.alphaStrong * hoverOpacity,
      );
    }
    return FoxyTheme.transparent;
  }
}

/// Paints a single table cell's animated hover/selection background without
/// rebuilding [child] or the enclosing [ShadTable] on hover frames.
class _FoxyHoverCellBackground extends StatelessWidget {
  final Listenable listenable;
  final Color Function() colorBuilder;
  final EdgeInsetsGeometry padding;
  final AlignmentGeometry alignment;
  final Widget child;

  const _FoxyHoverCellBackground({
    required this.listenable,
    required this.colorBuilder,
    required this.padding,
    required this.alignment,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: listenable,
      child: Padding(
        padding: padding,
        child: Align(alignment: alignment, child: child),
      ),
      builder: (_, content) => SizedBox.expand(
        child: ColoredBox(color: colorBuilder(), child: content),
      ),
    );
  }
}
