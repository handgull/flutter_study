class RepositoryException implements Exception {
  RepositoryException(this.error, [this.stack, this.cause]);

  String error;
  String? stack;

  /// What actually went wrong, kept for the logs: [error] is only
  /// its rendering, and a failed HTTP call renders the same whatever broke.
  final Object? cause;

  @override
  String toString() {
    return '$error${stack != null ? '\nStackTrace: $stack' : ''}';
  }
}
