import 'package:foxy_i18n/foxy_i18n.dart';

/// A paginated row record.
class SignedEntityBrief {
  final int id;
  final String? _name;
  final FoxyMessage? _message;

  const SignedEntityBrief({required this.id, required String this._name})
    : _message = null;
  const SignedEntityBrief.message({
    required this.id,
    required FoxyMessage this._message,
  }) : _name = null;

  String get name => displayName(FoxyTexts.chinese);

  String displayName(FoxyTexts texts) => _name ?? texts.resolve(_message!);
}

/// One side's data source for the signed-route picker: pure data + query
/// closures, shareable by multiple pickers.
class SignedEntitySource {
  final FoxyMessage title;
  final FoxyMessage errorLabel;

  /// [id] is parsed by the dialog (0 = unset); [name] is raw filter text.
  final Future<List<SignedEntityBrief>> Function(int page, int id, String name)
  fetch;
  final Future<int> Function(int id, String name) count;

  const SignedEntitySource({
    required this.title,
    required this.errorLabel,
    required this.fetch,
    required this.count,
  });
}
