import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:foxy/app/router/router_facade.dart';
import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/dialog/dialog_util.dart';
import 'package:foxy/shared/ui/form/foxy_field_help_resolver.dart';
import 'package:foxy/shared/ui/foxy_text_scope.dart';
import 'package:foxy_i18n/foxy_i18n.dart' show FoxyTexts;
import 'package:foxy_ui/foxy_ui.dart';
import 'package:get_it/get_it.dart';
import 'package:signals/signals_flutter.dart';

/// Wires a detail form into the global save shortcut (`Cmd/Ctrl+S`), the
/// router's unsaved-changes leave guard, and a sticky bottom action bar.
///
/// A load establishes a clean form. A successful save only marks the
/// submitted values clean, keeping edits made during the request dirty.
class FoxyDetailFormScope extends StatefulWidget {
  static final _scopes = <_FoxyDetailFormScopeState>[];

  final FieldControllerMixin viewModel;
  final ReadonlySignal<bool> loading;
  final ReadonlySignal<bool> submitting;
  final ReadonlySignal<String?> errorMessage;

  /// Pass the view model's persist method. The scope reports success or failure.
  final Future<void> Function() onSave;
  final List<Widget> extraActions;
  final Widget child;

  const FoxyDetailFormScope({
    super.key,
    required this.viewModel,
    required this.loading,
    required this.submitting,
    required this.errorMessage,
    required this.onSave,
    this.extraActions = const [],
    required this.child,
  });

  @override
  State<FoxyDetailFormScope> createState() => _FoxyDetailFormScopeState();

  /// Triggers [onSave] on the currently visible detail form on the top route.
  ///
  /// Returns `true` when an eligible visible form was found (even if it is
  /// currently busy loading or submitting).
  static bool saveActive() {
    for (var i = _scopes.length - 1; i >= 0; i--) {
      final scope = _scopes[i];
      if (!scope.mounted || !scope._isVisible) continue;
      unawaited(scope._save());
      return true;
    }
    return false;
  }
}

class _FoxyDetailFormScopeState extends State<FoxyDetailFormScope> {
  VoidCallback? _unregisterDirtyCheck;
  void Function()? _unsubscribeLoading;
  bool _wasLoading = false;
  bool _hasContentBelow = false;
  bool _pendingHasContentBelow = false;
  bool _fadeUpdateScheduled = false;

  bool get _isVisible {
    if (ModalRoute.of(context)?.isCurrent != true) return false;
    var hidden = false;
    context.visitAncestorElements((element) {
      final ancestor = element.widget;
      if (ancestor is Offstage && ancestor.offstage) {
        hidden = true;
        return false;
      }
      return true;
    });
    return !hidden;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final actionBar = _buildActionBar(context);
        final tableName = widget.viewModel.formTableName;
        final resolver =
            tableName != null &&
                GetIt.instance.isRegistered<FoxyFieldHelpResolver>()
            ? GetIt.instance.get<FoxyFieldHelpResolver>().localized(context.t)
            : null;
        final body = SignalBuilder(
          builder: (_) {
            if (!widget.loading.value) {
              if (resolver == null || tableName == null) return widget.child;
              return FoxyFormHelpScope(
                resolve: (child, fieldKey) =>
                    resolver.resolveForWidget(tableName, child, fieldKey),
                child: widget.child,
              );
            }
            if (constraints.hasBoundedHeight) {
              return const Center(child: FoxyLoadingIndicator());
            }
            return const SizedBox(
              height: 160,
              child: Center(child: FoxyLoadingIndicator()),
            );
          },
        );
        if (constraints.hasBoundedHeight) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: NotificationListener<ScrollNotification>(
                  onNotification: _handleScrollNotification,
                  child: NotificationListener<ScrollMetricsNotification>(
                    onNotification: _handleScrollMetricsNotification,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        body,
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          height: FoxyTheme.spacingLg,
                          child: IgnorePointer(
                            child: SignalBuilder(
                              builder: (_) {
                                if (widget.loading.value || !_hasContentBelow) {
                                  return const SizedBox.shrink();
                                }
                                final background = FoxyTheme.colorsOf(context)
                                    .background;
                                return DecoratedBox(
                                  key: const ValueKey(
                                    'foxy-detail-form-bottom-fade',
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        background.withValues(alpha: 0),
                                        background,
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actionBar,
            ],
          );
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [body, actionBar],
        );
      },
    );
  }

  @override
  void didUpdateWidget(covariant FoxyDetailFormScope oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel ||
        oldWidget.loading != widget.loading) {
      _unsubscribeSignals();
      _subscribeSignals();
    }
  }

  @override
  void dispose() {
    FoxyDetailFormScope._scopes.remove(this);
    _unregisterDirtyCheck?.call();
    _unsubscribeSignals();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    FoxyDetailFormScope._scopes.add(this);
    if (GetIt.instance.isRegistered<RouterFacade>()) {
      _unregisterDirtyCheck = GetIt.instance
          .get<RouterFacade>()
          .registerDirtyCheck(() => widget.viewModel.hasUnsavedChanges);
    }
    _subscribeSignals();
  }

  Widget _buildActionBar(BuildContext context) {
    final colors = FoxyTheme.colorsOf(context);
    final dirtyAccent = colors.warningAccent;

    return Padding(
      padding: const EdgeInsets.only(
        top: FoxyTheme.spacingMd,
        bottom: FoxyTheme.spacingLg,
      ),
      child: Container(
        key: const ValueKey('foxy-detail-form-action-bar'),
        padding: const EdgeInsets.symmetric(
          horizontal: FoxyTheme.spacingLg,
          vertical: FoxyTheme.spacingMd,
        ),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(FoxyTheme.radiusMd),
          border: Border.all(color: colors.border),
          boxShadow: FoxyTheme.cardShadow(colors, offset: const Offset(0, -1)),
        ),
        child: Row(
          spacing: FoxyTheme.spacingSm,
          children: [
            SignalBuilder(
              builder: (_) {
                final loading = widget.loading.value;
                final submitting = widget.submitting.value;
                return FoxyButton(
                  enabled: !loading && !submitting && widget.viewModel.canSave,
                  onPressed: () => unawaited(_save()),
                  child: Text(
                    submitting
                        ? context.t.common.saving
                        : context.t.common.save,
                  ),
                );
              },
            ),
            if (GetIt.instance.isRegistered<RouterFacade>())
              SignalBuilder(
                builder: (_) => FoxyButton.ghost(
                  enabled: !widget.submitting.value,
                  onPressed: () => GetIt.instance.get<RouterFacade>().goBack(),
                  child: Text(context.t.common.cancel),
                ),
              ),
            ...widget.extraActions,
            const Spacer(),
            ValueListenableBuilder<bool>(
              valueListenable: widget.viewModel.dirtyListenable,
              builder: (_, dirty, _) {
                if (!dirty) return const SizedBox.shrink();
                return FoxyBadge.tinted(
                  context.t.common.unsaved,
                  color: dirtyAccent,
                  dot: true,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  bool _handleScrollMetricsNotification(
    ScrollMetricsNotification notification,
  ) {
    if (notification.depth == 0) {
      _updateHasContentBelow(notification.metrics);
    }
    return false;
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.depth == 0) {
      _updateHasContentBelow(notification.metrics);
    }
    return false;
  }

  Future<void> _save() async {
    if (widget.loading.peek() ||
        widget.submitting.peek() ||
        !widget.viewModel.canSave) {
      return;
    }
    try {
      await widget.viewModel.saveWithSnapshot(widget.onSave);
      if (!mounted) return;
      DialogUtil.instance.successMessage(FoxyTexts.msg.common.saveSuccess);
    } catch (error) {
      if (!mounted) return;
      DialogUtil.instance.errorMessage(
        FoxyTexts.msg.errors.saveFailed(FoxyExceptions.describe(error)),
      );
    }
  }

  void _subscribeSignals() {
    _wasLoading = widget.loading.peek();
    if (!_wasLoading && widget.errorMessage.peek() == null) {
      widget.viewModel.markClean();
    }
    _unsubscribeLoading = widget.loading.subscribe((isLoading) {
      if (isLoading && _hasContentBelow) {
        _pendingHasContentBelow = false;
        if (mounted) setState(() => _hasContentBelow = false);
      }
      if (_wasLoading && !isLoading && widget.errorMessage.peek() == null) {
        widget.viewModel.markClean();
      }
      _wasLoading = isLoading;
    });
  }

  void _unsubscribeSignals() {
    _unsubscribeLoading?.call();
    _unsubscribeLoading = null;
  }

  void _updateHasContentBelow(ScrollMetrics metrics) {
    if (metrics.axis != Axis.vertical) return;
    final next = metrics.hasContentDimensions && metrics.extentAfter > 1;
    _pendingHasContentBelow = next;
    if (next == _hasContentBelow) return;
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      if (_fadeUpdateScheduled) return;
      _fadeUpdateScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _fadeUpdateScheduled = false;
        if (!mounted || _pendingHasContentBelow == _hasContentBelow) return;
        setState(() => _hasContentBelow = _pendingHasContentBelow);
      });
      return;
    }
    setState(() => _hasContentBelow = next);
  }
}
