/// Standard content-area heights for dialog placeholders and scrollable panels
/// (multiples of 120 logical pixels).
abstract final class DialogContentHeight {
  /// Loading and empty-state placeholder height.
  static const double small = 120;

  /// Secondary scrollable panel inside medium dialogs (e.g. release notes).
  static const double medium = 240;

  /// Primary list or preview panel inside large dialogs.
  static const double large = 360;
}
