import 'package:foxy_i18n/src/l10n/foxy_message_ids.dart';

/// Immutable, locale-independent message reference with value equality.
///
/// Parameterless entries can be declared as compile-time constants via
/// [FoxyMessage.of], allowing pure Dart annotations, enums, flags, and
/// background workers to carry typed message identities without depending on
/// the catalog runtime.
///
/// Internal technical codes (such as `UNK_6` or `TRIGGERED`) and unit-test
/// fixtures may use [FoxyMessage.literal] so non-translatable literals never
/// pollute the translation catalog.
base class FoxyMessage {
  final FoxyMessageId? id;
  final String? literal;
  final List<Object> args;

  /// Runtime constructor that freezes [args] and returns a [FoxyMessage].
  factory FoxyMessage.create(FoxyMessageId id, [List<Object> args = const []]) {
    final frozen = args.isEmpty
        ? const <Object>[]
        : List<Object>.unmodifiable(args);
    return FoxyMessage.of(id, frozen);
  }

  const FoxyMessage.literal(String this.literal) : id = null, args = const [];

  const FoxyMessage.of(FoxyMessageId this.id, [this.args = const []])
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
