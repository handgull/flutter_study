import 'package:talker/talker.dart';

abstract class Repository {
  const Repository();

  Talker get logger;

  /// Runs [block], leaving in the log how it went.
  Future<T> guard<T>(String operation, Future<T> Function() block) async {
    try {
      logger.info('[$runtimeType] $operation...');
      final result = await block();
      logger.info('[$runtimeType] $operation: done!');
      return result;
    } catch (error, stack) {
      logger.error('[$runtimeType] $operation: ', error, stack);
      rethrow;
    }
  }
}
