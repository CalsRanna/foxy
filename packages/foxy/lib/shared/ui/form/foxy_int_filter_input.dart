import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';

/// Integer filter input: a [FoxyStringInput] restricted to
/// [IntFilterFieldController].
class FoxyIntFilterInput extends FoxyStringInput {
  /// Whether typing the fallback (for example, zero) is distinct from blank.
  final bool includeFallback;

  const FoxyIntFilterInput({
    super.key,
    required IntFilterFieldController controller,
    this.includeFallback = false,
    super.focusNode,
    super.placeholder,
    super.enabled,
    super.onChanged,
    super.onSubmitted,
  }) : super(controller: controller);
}
