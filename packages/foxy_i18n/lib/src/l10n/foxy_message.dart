import 'package:foxy_i18n/src/l10n/foxy_text_id.dart';

/// A message guaranteed at generation and validation time to fit the 12-unit
/// form field label budget, or a short ASCII technical literal.
final class FoxyFieldLabel extends FoxyMessage {
  const FoxyFieldLabel.literal(super.literal) : super.literal();

  const FoxyFieldLabel.of(super.id, [super.args]) : super.of();

  @override
  String toString() => literal != null
      ? 'FoxyFieldLabel.literal($literal)'
      : args.isEmpty
      ? 'FoxyFieldLabel($key)'
      : 'FoxyFieldLabel($key, $args)';
}

/// Immutable, locale-independent message reference with value equality.
///
/// Parameterless entries can be declared as compile-time constants via
/// [FoxyMessage.of] (and [FoxyFieldLabel.of] for form labels), allowing pure
/// Dart annotations, enums, flags, and background workers to carry typed
/// message identities without depending on the catalog runtime.
///
/// Internal technical codes (such as `UNK_6` or `TRIGGERED`) and unit-test
/// fixtures may use [FoxyMessage.literal] so non-translatable literals never
/// pollute the translation catalog.
base class FoxyMessage {
  final FoxyTextId? id;
  final String? literal;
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

  const FoxyMessage.literal(String this.literal) : id = null, args = const [];

  const FoxyMessage.of(FoxyTextId this.id, [this.args = const []])
    : literal = null;

  @override
  int get hashCode => Object.hash(id, literal, Object.hashAll(args));

  bool get isLiteral => literal != null;

  /// Stable ASCII catalog path used by community language packs and diagnostics,
  /// or the raw literal text for [FoxyMessage.literal].
  String get key => id?.path ?? literal!;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FoxyMessage) return false;
    if (id != other.id ||
        literal != other.literal ||
        args.length != other.args.length) {
      return false;
    }
    for (var i = 0; i < args.length; i++) {
      if (args[i] != other.args[i]) return false;
    }
    return true;
  }

  @override
  String toString() => literal != null
      ? 'FoxyMessage.literal($literal)'
      : args.isEmpty
      ? 'FoxyMessage($key)'
      : 'FoxyMessage($key, $args)';
}
