import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxy/entity/feature_entity.dart';
import 'package:foxy/router/router_menu.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Command-palette dialog for jumping directly to any desktop module.
class QuickJumpDialog extends StatefulWidget {
  final List<FeatureEntity> features;
  final RouterMenu activeMenu;
  final void Function(RouterMenu menu, {RouterMenu? parentMenu}) onSelect;

  const QuickJumpDialog({
    super.key,
    required this.features,
    required this.activeMenu,
    required this.onSelect,
  });

  @override
  State<QuickJumpDialog> createState() => _QuickJumpDialogState();
}

class _QuickJumpDialogState extends State<QuickJumpDialog> {
  static const _itemExtent = 52.0;

  final _queryController = TextEditingController();
  final _scrollController = ScrollController();
  late final List<_QuickJumpEntry> _allEntries = _buildEntries(widget.features);
  late List<_QuickJumpEntry> _filteredEntries = _allEntries;
  var _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final colors = theme.colorScheme;

    return Focus(
      onKeyEvent: _handleKeyEvent,
      child: ShadDialog(
        constraints: const BoxConstraints(maxWidth: 520),
        padding: EdgeInsets.zero,
        gap: 0,
        removeBorderRadiusWhenTiny: false,
        closeIcon: const SizedBox.shrink(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSearchHeader(colors),
            Divider(height: 1, thickness: 1, color: colors.border),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 360),
              child: _filteredEntries.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Text('没有匹配的模块', style: theme.textTheme.muted),
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      itemExtent: _itemExtent,
                      itemCount: _filteredEntries.length,
                      itemBuilder: (context, index) =>
                          _buildItem(context, _filteredEntries[index], index),
                    ),
            ),
            Divider(height: 1, thickness: 1, color: colors.border),
            _buildFooter(colors),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _queryController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildFooter(ShadColorScheme colors) {
    final hintStyle = TextStyle(fontSize: 11, color: colors.mutedForeground);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        spacing: 14,
        children: [
          Text('↑↓ 选择', style: hintStyle),
          Text('↵ 跳转', style: hintStyle),
          Text('Esc 关闭', style: hintStyle),
          const Spacer(),
          Text('共 ${_filteredEntries.length} 项', style: hintStyle),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, _QuickJumpEntry entry, int index) {
    final colors = ShadTheme.of(context).colorScheme;
    final selected = index == _selectedIndex;
    final isCurrent = entry.menu == widget.activeMenu;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          if (_selectedIndex != index) {
            setState(() => _selectedIndex = index);
          }
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _selectEntry(entry),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: selected ? colors.accent : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              spacing: 10,
              children: [
                Icon(
                  entry.menu.icon,
                  size: 16,
                  color: selected || isCurrent
                      ? colors.primary
                      : colors.mutedForeground,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        entry.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: colors.foreground,
                        ),
                      ),
                      if (entry.subtitle.isNotEmpty)
                        Text(
                          entry.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: colors.mutedForeground,
                          ),
                        ),
                    ],
                  ),
                ),
                if (entry.category.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colors.muted,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      entry.category.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: colors.mutedForeground,
                      ),
                    ),
                  ),
                if (isCurrent)
                  Text(
                    '当前',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: colors.primary,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchHeader(ShadColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      child: Row(
        spacing: 8,
        children: [
          Icon(LucideIcons.search, size: 16, color: colors.mutedForeground),
          Expanded(
            child: ShadInput(
              controller: _queryController,
              autofocus: true,
              placeholder: const Text('搜索模块名称或英文标识…'),
              decoration: const ShadDecoration(
                border: ShadBorder.none,
                focusedBorder: ShadBorder.none,
                secondaryFocusedBorder: ShadBorder.none,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              onChanged: _onQueryChanged,
              onSubmitted: (_) => _confirmSelection(),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmSelection() {
    if (_filteredEntries.isEmpty) return;
    _selectEntry(_filteredEntries[_selectedIndex]);
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      _moveSelection(1);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      _moveSelection(-1);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
      _confirmSelection();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      Navigator.of(context).pop();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _moveSelection(int delta) {
    if (_filteredEntries.isEmpty) return;
    final nextIndex =
        (_selectedIndex + delta + _filteredEntries.length) %
        _filteredEntries.length;
    setState(() => _selectedIndex = nextIndex);
    _scrollToIndex(nextIndex);
  }

  void _onQueryChanged(String value) {
    final trimmed = value.trim().toLowerCase();
    final matches = trimmed.isEmpty
        ? _allEntries
        : _filterAndRank(_allEntries, trimmed);
    setState(() {
      _filteredEntries = matches;
      _selectedIndex = 0;
    });
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _scrollToIndex(int index) {
    if (!_scrollController.hasClients) return;
    final targetTop = index * _itemExtent;
    final targetBottom = targetTop + _itemExtent;
    final currentOffset = _scrollController.offset;
    final viewportHeight = _scrollController.position.viewportDimension;
    if (targetTop < currentOffset) {
      _scrollController.jumpTo(targetTop);
    } else if (targetBottom > currentOffset + viewportHeight) {
      _scrollController.jumpTo(targetBottom - viewportHeight);
    }
  }

  void _selectEntry(_QuickJumpEntry entry) {
    Navigator.of(context).pop();
    widget.onSelect(entry.menu, parentMenu: entry.parentMenu);
  }

  static List<_QuickJumpEntry> _buildEntries(List<FeatureEntity> features) {
    final fixedMenus = RouterMenu.sidebarMenus(const []).toSet();
    final featureByMenu = {
      for (final feature in features) feature.routerMenu: feature,
    };
    return RouterMenu.values.map((menu) {
      final feature = featureByMenu[menu.name];
      final isFixed = fixedMenus.contains(menu);
      final isPinned = isFixed || (feature?.isPinned ?? false);
      final title = menu.label;
      final subtitle = feature == null
          ? ''
          : feature.description.isNotEmpty
          ? feature.description
          : feature.name;
      return _QuickJumpEntry(
        menu: menu,
        title: title,
        featureName: feature?.name ?? '',
        subtitle: subtitle,
        category: feature?.category ?? '',
        parentMenu: isPinned ? null : RouterMenu.more,
      );
    }).toList();
  }

  static List<_QuickJumpEntry> _filterAndRank(
    List<_QuickJumpEntry> entries,
    String query,
  ) {
    final tokens = query.split(RegExp(r'\s+')).where((t) => t.isNotEmpty);
    final matched = entries
        .where((entry) => tokens.every(entry.searchText.contains))
        .toList();
    matched.sort((a, b) => a.rankFor(query).compareTo(b.rankFor(query)));
    return matched;
  }
}

final class _QuickJumpEntry {
  final RouterMenu menu;
  final String title;
  final String featureName;
  final String subtitle;
  final String category;
  final RouterMenu? parentMenu;
  late final String _lowerTitle = title.toLowerCase();
  late final String _lowerFeatureName = featureName.toLowerCase();
  late final String _lowerMenuName = menu.name.toLowerCase();
  late final String searchText = [
    _lowerTitle,
    _lowerFeatureName,
    subtitle.toLowerCase(),
    _lowerMenuName,
    category.toLowerCase(),
  ].join(' ');

  _QuickJumpEntry({
    required this.menu,
    required this.title,
    required this.featureName,
    required this.subtitle,
    required this.category,
    required this.parentMenu,
  });

  int rankFor(String query) {
    if (_lowerTitle == query || _lowerFeatureName == query) return 0;
    if (_lowerTitle.startsWith(query) || _lowerFeatureName.startsWith(query)) {
      return 1;
    }
    if (_lowerTitle.contains(query) || _lowerFeatureName.contains(query)) {
      return 2;
    }
    if (_lowerMenuName.startsWith(query)) return 3;
    return 4;
  }
}
