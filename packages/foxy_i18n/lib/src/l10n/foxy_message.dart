import 'package:foxy_i18n/src/l10n/foxy_text_id.dart';

/// A message guaranteed at generation and validation time to fit the 12-unit
/// form field label budget.
final class FoxyFieldLabel extends FoxyMessage {
  const FoxyFieldLabel.of(super.id, [super.args]) : super.of();

  @override
  String toString() =>
      args.isEmpty ? 'FoxyFieldLabel($key)' : 'FoxyFieldLabel($key, $args)';
}

/// Immutable, locale-independent message reference with value equality.
///
/// Parameterless entries can be declared as compile-time constants via
/// [FoxyMessage.of] (and [FoxyFieldLabel.of] for form labels), allowing pure
/// Dart annotations, enums, flags, and background workers to carry typed
/// message identities without depending on the catalog runtime.
base class FoxyMessage {
  final FoxyTextId id;
  final List<Object> args;

  /// Runtime constructor that freezes [args] and returns a [FoxyFieldLabel]
  /// when [id] belongs to a form field label namespace.
  factory FoxyMessage.create(FoxyTextId id, [List<Object> args = const []]) {
    final frozen = args.isEmpty
        ? const <Object>[]
        : List<Object>.unmodifiable(args);
    return id.isField
        ? FoxyFieldLabel.of(id, frozen)
        : FoxyMessage.of(id, frozen);
  }

  const FoxyMessage.of(this.id, [this.args = const []]);

  @override
  int get hashCode => Object.hash(id, Object.hashAll(args));

  /// Stable ASCII catalog path used by community language packs and diagnostics.
  String get key => id.path;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FoxyMessage) return false;
    if (id != other.id || args.length != other.args.length) return false;
    for (var i = 0; i < args.length; i++) {
      if (args[i] != other.args[i]) return false;
    }
    return true;
  }

  @override
  String toString() =>
      args.isEmpty ? 'FoxyMessage($key)' : 'FoxyMessage($key, $args)';
}
