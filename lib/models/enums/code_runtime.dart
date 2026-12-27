/// Where a piece of code can run.
enum CodeRuntime {
  /// The playground console.
  dart,

  /// The playground preview.
  flutter,

  /// Nowhere in a browser: `dart:io`, native code, third-party packages.
  none,
}
