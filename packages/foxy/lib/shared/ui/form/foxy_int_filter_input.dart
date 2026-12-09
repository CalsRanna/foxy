import 'package:foxy/shared/form/field_controller.dart';
import 'package:foxy/shared/ui/form/foxy_string_input.dart';

/// Integer filter input: a [FoxyStringInput] restricted to
/// [IntFilterFieldController].
///
/// Submission and clear behavior are inherited unchanged; the narrowed
/// controller type marks an integer filter and keeps text controllers out.
class FoxyIntFilterInput extends FoxyStringInput {
  const FoxyIntFilterInput({
    super.key,
    required IntFilterFieldController controller,
    super.placeholder,
    super.enabled,
    super.onChanged,
    super.onSubmitted,
  }) : super(controller: controller);
}
