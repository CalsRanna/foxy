enum ReleaseChannel {
  stable,
  nightly;

  /// Fixed for the lifetime of the executable, including worker isolates.
  static const installed = String.fromEnvironment('FOXY_CHANNEL') == 'nightly'
      ? nightly
      : stable;
}
