import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:foxy_widget/src/layout/foxy_loading_indicator.dart';
import 'package:foxy_widget/src/token/foxy_font_size.dart';
import 'package:foxy_widget/src/token/foxy_icon_size.dart';
import 'package:foxy_widget/src/token/foxy_radius.dart';
import 'package:foxy_widget/src/token/foxy_spacing.dart';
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

  /// Whether cell text defaults to tabular monospace typography (for IDs/keys).
  final bool mono;

  // The field is `double?` while the fixed constructor takes a required
  // non-null `double`, so `this.width` cannot be an initializing formal.
  const FoxyTableColumn.fixed({
    required this.label,
    required double width,
    required this.cell,
    this.headerCell,
    this.cellPadding,
    this.cellAlignment,
    this.mono = false,
  }) : width = width, // ignore: prefer_initializing_formals
       flex = 0;

  const FoxyTableColumn.flex({
    required this.label,
    this.flex = 1,
    required this.cell,
    this.headerCell,
    this.cellPadding,
    this.cellAlignment,
    this.mono = false,
  }) : width = null;

  /// Compact selection column (radio / checkbox) without a header label.
  const FoxyTableColumn.selection({
    required this.cell,
    double width = 56,
    this.headerCell,
  }) : label = '',
       width = width, // ignore: prefer_initializing_formals
       flex = 0,
       cellPadding = const EdgeInsets.symmetric(horizontal: 12),
       cellAlignment = Alignment.center,
       mono = false;
}

class _FoxyDataTableState<T> extends State<FoxyDataTable<T>> {
  static const _doubleTapTimeout = Duration(milliseconds: 300);

  /// Compact desktop row height balancing scan density and icon room.
  static const _rowHeight = 42.0;

  static const _monoStyle = TextStyle(
    fontFamily: 'monospace',
    fontFamilyFallback: [
      'SF Mono',
      'Menlo',
      'Consolas',
      'monospace',
      'Microsoft YaHei UI',
    ],
    fontFeatures: [FontFeature.tabularFigures()],
  );

  // Double-tap detection state.
  int? _lastTappedRow;
  Timer? _doubleTapTimer;
  int? _hoveredRow;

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
        // Remaining width for flex columns; floors at 120 in narrow windows.
        final remaining = max(120.0, innerWidth - fixedTotal);
        final rows = widget.rows;

        final colorScheme = ShadTheme.of(context).colorScheme;
        final headerTextStyle = TextStyle(
          color: colorScheme.mutedForeground,
          fontSize: FoxyFontSize.small,
          fontWeight: FontWeight.w600,
        );

        final hasRowTap =
            widget.onRowTap != null || widget.onRowDoubleTap != null;
        Widget table = ShadTable(
          builder: (context, vicinity) {
            final row = vicinity.row;
            if (row < 0 || row >= rows.length) {
              return const ShadTableCell(height: _rowHeight, child: SizedBox());
            }
            final column = columns[vicinity.column];
            return ShadTableCell(
              height: _rowHeight,
              padding: column.cellPadding,
              alignment: column.cellAlignment,
              child: DefaultTextStyle.merge(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: column.mono ? _monoStyle : null,
                child: column.cell(context, rows[row]),
              ),
            );
          },
          columnCount: columns.length,
          rowCount: rows.length,
          rowSpanExtent: (_) => const FixedTableSpanExtent(_rowHeight),
          header: (context, column) {
            final headerCell = columns[column].headerCell;
            if (headerCell != null) return headerCell(context);
            final label = columns[column].label;
            // Empty label -> blank header cell (e.g. a checkbox column).
            return ShadTableCell.header(
              height: _rowHeight,
              style: headerTextStyle,
              child: label.isEmpty
                  ? const SizedBox()
                  : Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
            );
          },
          columnSpanExtent: (column) {
            final width = columns[column].width;
            if (width != null) return FixedTableSpanExtent(width);
            return FixedTableSpanExtent(
              flexTotal == 0
                  ? remaining
                  : remaining * columns[column].flex / flexTotal,
            );
          },
          onRowTap: hasRowTap ? _handleRowTap : null,
          onRowSecondaryTapDown: _handleRowSecondaryTapDown,
          onHoveredRowIndex: (row) {
            if (_hoveredRow != row) {
              setState(() => _hoveredRow = row);
            }
          },
          rowSpanBackgroundDecoration: (row) {
            if (row == 0) {
              return TableSpanDecoration(
                color: colorScheme.muted.withValues(alpha: 0.72),
                border: TableSpanBorder(
                  trailing: BorderSide(color: colorScheme.border),
                ),
              );
            }
            final dataRow = row - 1; // header occupies row 0
            if (dataRow < 0 || dataRow >= rows.length) return null;
            final isLast = dataRow == rows.length - 1;
            final border = TableSpanBorder(
              trailing: isLast
                  ? BorderSide.none
                  : BorderSide(
                      color: colorScheme.border.withValues(alpha: 0.6),
                    ),
            );
            final keyOf = widget.keyOf;
            final selectedKey = widget.selectedKey;
            final isSelected =
                keyOf != null &&
                selectedKey != null &&
                keyOf(rows[dataRow]) == selectedKey;
            final isHovered = _hoveredRow == row;

            if (isSelected) {
              return TableSpanDecoration(
                color: colorScheme.primary.withValues(
                  alpha: isHovered ? 0.13 : 0.09,
                ),
                border: border,
              );
            }
            if (isHovered) {
              return TableSpanDecoration(
                color: colorScheme.accent.withValues(alpha: 0.85),
                border: border,
              );
            }
            return TableSpanDecoration(border: border);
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
              borderRadius: BorderRadius.circular(FoxyRadius.md),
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
                    spacing: FoxySpacing.sm,
                    children: [
                      Icon(
                        LucideIcons.inbox,
                        size: FoxyIconSize.md,
                        color: colorScheme.mutedForeground.withValues(
                          alpha: 0.75,
                        ),
                      ),
                      Text(
                        widget.emptyText,
                        style: TextStyle(
                          color: colorScheme.mutedForeground,
                          fontSize: FoxyFontSize.body,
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
                AbsorbPointer(child: table),
                Positioned.fill(
                  top: _rowHeight,
                  child: ColoredBox(
                    color: colorScheme.card.withValues(alpha: 0.6),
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
    // Only release internally created controllers; externally provided ones
    // are the caller's responsibility.
    if (widget.verticalScrollController == null) {
      _verticalScrollController.dispose();
    }
    super.dispose();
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
}
