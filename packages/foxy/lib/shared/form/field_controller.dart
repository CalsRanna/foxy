import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:foxy_core/foxy_core.dart';
import 'package:foxy_game/definition.dart';

// Exported for generated parts: the view-model .g.dart is `part of` the
// parent library and cannot import on its own; the generated code's
// FoxyException/FoxyExceptions.describe resolve through this file's import scope
// (AGENTS.md requires every generated-VM shell to mix in
// FieldControllerMixin).
export 'package:foxy_core/foxy_core.dart'
    show
        BusyException,
        CopyNotSupportedException,
        DatabaseNotConnectedException,
        DuplicateKeyException,
        FoxyException,
        FoxyExceptions,
        IdExhaustedException,
        InvalidPrimaryKeyException,
        LinkNotLoadedException,
        RecordNotFoundException,
        UpdateErrorKind,
        UpdateException,
        ValidationException;

/// Floating-point field: empty string counts as 0.0; invalid input throws
/// [FormatException].
class DoubleFieldController extends NumberFieldController<double> {
  @override
  String format(double value) => FormatUtil.formatNum(value);

  @override
  double parse(String text) => FieldParser.parseDoubleField(text);
}

/// Enum field: holds one nullable value, falling back to [fallback] when
/// nothing is selected.
///
/// [fallback] makes the previously scattered `?? 0` semantics explicit, so
/// every field's default is documented.
class EnumFieldController<T> extends FieldController<T> {
  final controller = ValueNotifier<T?>(null);
  final T fallback;

  EnumFieldController({required this.fallback});

  @override
  void addListener(VoidCallback listener) => controller.addListener(listener);

  @override
  T collect() => controller.value ?? fallback;

  @override
  void dispose() => controller.dispose();

  @override
  void init(T value) => controller.value = value;

  @override
  void removeListener(VoidCallback listener) =>
      controller.removeListener(listener);

  @override
  Object? snapshot() => controller.value;
}

/// Detail-form field controllers: co-locate "field type → format/parse
/// rules" at the field declaration.
///
/// [FieldControllerMixin] provides "declare-and-register": controllers
/// auto-register when declared and are disposed uniformly, eliminating
/// manual lists and missed-dispose risks:
///
/// ```dart
/// class MyViewModel with FieldControllerMixin {
///   late final entryController = registerController(IntFieldController());
///   late final nameController = registerController(StringFieldController());
///   late final speedController = registerController(DoubleFieldController());
///   late final flagsController = registerController(FlagFieldController());
///   late final typeController = registerController(EnumFieldController<int>(fallback: 0));
///
///   void initForm(Entity e) {
///     entryController.init(e.entry);
///     nameController.init(e.name);
///     speedController.init(e.speed);
///     flagsController.init(e.flags);
///     typeController.init(e.type);
///   }
///
///   Entity collect() => Entity(
///     entry: entryController.collect(),
///     name: nameController.collect(),
///     speed: speedController.collect(),
///     flags: flagsController.collect(),
///     type: typeController.collect(),
///   );
///
///   void dispose() => disposeControllers();
/// }
/// ```
sealed class FieldController<T> {
  /// Listens to the underlying control's changes.
  void addListener(VoidCallback listener);

  /// Reads the underlying control and parses it into a field value;
  /// invalid input throws [FormatException].
  T collect();

  void dispose();

  /// Initializes the underlying control with an entity value.
  void init(T value);

  /// Removes the underlying control's listener.
  void removeListener(VoidCallback listener);

  /// Returns a comparable representation of the current UI value for
  /// dirty-state checks without throwing on invalid edit drafts.
  Object? snapshot();
}

/// ViewModel-side FieldController lifecycle management.
///
/// Provides "declare-and-register", replacing manual [FieldController]
/// lists and dispose loops:
///
/// ```dart
/// class MyViewModel with FieldControllerMixin {
///   late final entryController = registerController(IntFieldController());
///   late final nameController = registerController(StringFieldController());
///
///   void dispose() => disposeControllers();
/// }
/// ```
mixin FieldControllerMixin {
  final _fieldControllers = <FieldController>[];
  final _dirty = ValueNotifier<bool>(false);
  Map<FieldController, Object?>? _cleanSnapshots;
  Map<FieldController, Object?>? _submittedSnapshots;

  /// Disposed flag: when a slow initSignals query (cold connection/remote
  /// DB) returns after the page is destroyed, writing to a disposed
  /// TextEditingController throws FlutterError in debug. Both generated and
  /// hand-written initSignals check this flag after await before touching
  /// controllers/signals.
  bool _disposed = false;

  /// Detail editors require a successfully loaded record or new draft.
  bool get canSave => true;

  /// Reactive dirty flag updated whenever tracked controllers change or the
  /// clean baseline is refreshed.
  ValueListenable<bool> get dirtyListenable => _dirty;

  /// Physical table key for this form's semantics lookup (e.g. `item_template`
  /// or `foxy.dbc_spell`), overridden by generated form ViewModels.
  String? get formTableName => null;

  /// Whether any tracked controller differs from the last clean snapshot.
  bool get hasUnsavedChanges {
    final snapshots = _cleanSnapshots;
    if (snapshots == null) return false;
    return snapshots.entries.any(
      (entry) => entry.key.snapshot() != entry.value,
    );
  }

  /// Whether already disposed (true after disposeControllers).
  bool get isDisposed => _disposed;

  /// Keep a reassigned key in the submitted snapshot without replacing a
  /// newer draft typed while the insert was pending.
  void applyStoredKey(IntFieldController controller, int key) {
    if (_disposed) return;
    final submitted = _submittedSnapshots;
    if (submitted == null || controller.snapshot() == submitted[controller]) {
      controller.init(key);
    }
    submitted?[controller] = controller.format(key);
  }

  void disposeControllers() {
    _disposed = true;
    _cleanSnapshots = null;
    for (final controller in _fieldControllers) {
      controller.removeListener(_onFieldChanged);
      controller.dispose();
    }
    _dirty.dispose();
  }

  /// Records the current controller values as the clean baseline.
  void markClean() {
    _cleanSnapshots = _snapshot();
    _syncDirtyState();
  }

  T registerController<T extends FieldController>(T controller) {
    _fieldControllers.add(controller);
    controller.addListener(_onFieldChanged);
    return controller;
  }

  /// Advance the baseline only to the values submitted by a successful save.
  Future<void> saveWithSnapshot(Future<void> Function() save) async {
    final submitted = _snapshot();
    _submittedSnapshots = submitted;
    try {
      await save();
      if (_disposed) return;
      _cleanSnapshots = submitted;
      _syncDirtyState();
    } finally {
      _submittedSnapshots = null;
    }
  }

  /// Updates the clean baseline for [controller] after an out-of-band save
  /// (such as a DBC locale editor dialog) syncs its value from persistence.
  void syncCleanSnapshot(FieldController controller) {
    final snapshots = _cleanSnapshots;
    if (snapshots == null || !snapshots.containsKey(controller)) return;
    snapshots[controller] = controller.snapshot();
    _submittedSnapshots?[controller] = snapshots[controller];
    _syncDirtyState();
  }

  /// Updates the clean baseline for each controller in [controllers].
  void syncCleanSnapshots(Iterable<FieldController> controllers) {
    controllers.forEach(syncCleanSnapshot);
  }

  void _onFieldChanged() {
    if (_disposed) return;
    _syncDirtyState();
  }

  Map<FieldController, Object?> _snapshot() => {
    for (final controller in _fieldControllers)
      controller: controller.snapshot(),
  };

  void _syncDirtyState() {
    if (_disposed) return;
    final dirty = hasUnsavedChanges;
    if (_dirty.value != dirty) {
      _dirty.value = dirty;
    }
  }
}

/// Bit-flag field: formats and parses bit-flag values for display.
class FlagFieldController extends TextBackedFieldController<int> {
  static final _legacyDisplay = RegExp(r'^(-?\d+) \(0x[0-9a-fA-F]+\)$');

  @override
  String format(int value) => formatFlagValue(value);

  @override
  int parse(String text) => parseFlagValue(text);

  /// Formats a flag integer as its decimal value, e.g. `123`.
  static String formatFlagValue(int value) => value.toString();

  /// Accept the old `9 (0x00000009)` display without ignoring arbitrary suffixes.
  static int parseFlagValue(String text) {
    final trimmed = text.trim();
    final legacy = _legacyDisplay.firstMatch(trimmed);
    return FieldParser.parseIntField(legacy?.group(1) ?? trimmed);
  }
}

/// Integer field: empty string counts as 0; invalid input throws
/// [FormatException].
class IntFieldController extends NumberFieldController<int> {
  @override
  String format(int value) => FormatUtil.formatNum(value);

  @override
  int parse(String text) => FieldParser.parseIntField(text);
}

/// A group of typed controllers for one physical integer column.
///
/// A dynamic field's edit semantics switch with the discriminator field
/// (number/enum/Flags/reference); a single [IntFieldController] cannot be
/// handed to `FoxyEnumPicker`/`FoxyFlagPicker` directly.
/// This class holds three existing typed controllers and forwards reads/
/// writes by the current [editor], solving the "one physical int field
/// needs several existing typed controllers" adaptation; it takes no part
/// in labels, options, reference resolution or widget building.
class IntFieldControllerGroup extends FieldController<int> {
  final IntFieldController numberController = IntFieldController();
  final EnumFieldController<int> enumController = EnumFieldController<int>(
    fallback: 0,
  );
  final FlagFieldController flagController = FlagFieldController();

  IntegerFieldEditor _editor;
  int _lastValidValue = 0;
  bool _syncing = false;
  final _listeners = <VoidCallback>[];

  IntFieldControllerGroup({this._editor = IntegerFieldEditor.number}) {
    numberController.addListener(_onNumberChanged);
    enumController.addListener(_onEnumChanged);
    flagController.addListener(_onFlagChanged);
  }

  IntegerFieldEditor get editor => _editor;

  int? get _flagValue {
    try {
      return flagController.collect();
    } on FormatException {
      return null;
    }
  }

  int? get _numberValue {
    final text = numberController.controller.text.trim();
    return text.isEmpty ? 0 : int.tryParse(text);
  }

  @override
  void addListener(VoidCallback listener) => _listeners.add(listener);

  @override
  int collect() {
    return switch (_editor) {
      IntegerFieldEditor.number ||
      IntegerFieldEditor.reference => numberController.collect(),
      IntegerFieldEditor.enumValue => enumController.collect(),
      IntegerFieldEditor.flags => flagController.collect(),
    };
  }

  /// Switches the current editor.
  ///
  /// Idempotent: returns immediately when the editor is unchanged, touching
  /// no text state — a GameObject-type switch calls this on all 24 groups,
  /// so drafts the user is typing in other fields must not be cleared.
  ///
  /// A hidden controller may still hold a partial draft. On a real switch,
  /// restore the last valid integer before any adapter can read that draft.
  void configure(IntegerFieldEditor editor) {
    if (editor == _editor) return;
    final previous = snapshot();
    if (_numberValue == null || _flagValue == null) _setAll(_lastValidValue);
    _editor = editor;
    if (previous != snapshot()) _notify();
  }

  @override
  void dispose() {
    numberController.dispose();
    enumController.dispose();
    flagController.dispose();
    _listeners.clear();
  }

  @override
  void init(int value) {
    final changed = value != _lastValidValue;
    _setAll(value);
    if (changed) _notify();
  }

  @override
  void removeListener(VoidCallback listener) => _listeners.remove(listener);

  @override
  Object? snapshot() => switch (_editor) {
    IntegerFieldEditor.number ||
    IntegerFieldEditor.reference => numberController.snapshot(),
    // Compare the same integer equally across text and enum editors.
    IntegerFieldEditor.enumValue => enumController.collect().toString(),
    IntegerFieldEditor.flags => flagController.snapshot(),
  };

  void _notify() {
    for (final listener in List.of(_listeners)) {
      listener();
    }
  }

  void _onEnumChanged() {
    if (_syncing) return;
    _syncFromValue(enumController.collect());
  }

  void _onFlagChanged() {
    if (_syncing) return;
    final value = _flagValue;
    if (value == null) return;
    _syncFromValue(value);
  }

  void _onNumberChanged() {
    if (_syncing) return;
    final value = _numberValue;
    // Invalid non-empty text (e.g. `-`) is an edit draft: not synced, not
    // notified; collect() on save still throws FormatException, caught by
    // the validation layer.
    if (value == null) return;
    _syncFromValue(value);
  }

  void _setAll(int value, {bool preserveFlagDraft = false}) {
    _lastValidValue = value;
    _syncing = true;
    try {
      numberController.init(value);
      enumController.init(value);
      if (!preserveFlagDraft) flagController.init(value);
    } finally {
      _syncing = false;
    }
  }

  /// Syncs the visible controller's valid changes into the other two typed
  /// controllers, guarded against re-entry with `_syncing`; equal-to-last
  /// valid integers produce no spurious notifications.
  void _syncFromValue(int value) {
    if (value == _lastValidValue) return;
    // Rewriting the typed mask would reset the caret and turn a blank into 0.
    _setAll(value, preserveFlagDraft: _flagValue == value);
    _notify();
  }
}

/// Integer filter field: empty, whitespace-only or unparsable text collects
/// as [fallback] instead of throwing, so searching never fails on a
/// half-typed value.
///
/// [fallback] mirrors the filter's `@FoxyFilter.integer(defaultValue:)`
/// sentinel: the repository compares the field against it to mean
/// "no filter".
class IntFilterFieldController extends TextBackedFieldController<int> {
  /// Value collected for empty or unparsable text.
  final int fallback;

  IntFilterFieldController({required this.fallback});

  /// Clears the visible text; the next [collect] returns [fallback].
  void clear() => controller.text = '';

  /// Returns null only for a blank filter. Unlike [collect], this throws
  /// [FormatException] for invalid drafts and preserves an explicit zero.
  int? collectOptional() {
    final text = controller.text.trim();
    return text.isEmpty ? null : int.parse(text);
  }

  @override
  String format(int value) => value.toString();

  @override
  int parse(String text) => int.tryParse(text.trim()) ?? fallback;
}

/// Integer field: empty string counts as 0; invalid input throws
/// [FormatException].
sealed class NumberFieldController<T extends num>
    extends TextBackedFieldController<T> {}

/// Plain text field: passed through verbatim.
class StringFieldController extends TextBackedFieldController<String> {
  @override
  String format(String value) => value;

  @override
  String parse(String text) => text;
}

/// Text-controller family: holds a [TextEditingController], handling
/// two-way string conversion.
sealed class TextBackedFieldController<T> extends FieldController<T> {
  final controller = TextEditingController();

  @override
  void addListener(VoidCallback listener) => controller.addListener(listener);

  @override
  T collect() => parse(controller.text);

  @override
  void dispose() => controller.dispose();

  String format(T value);

  @override
  void init(T value) => controller.text = format(value);

  T parse(String text);

  @override
  void removeListener(VoidCallback listener) =>
      controller.removeListener(listener);

  @override
  Object? snapshot() => controller.text;
}
