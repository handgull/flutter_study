import 'package:flutter_study/exceptions/repository_exception.dart';
import 'package:talker/talker.dart';

abstract class Repository {
  const Repository();

  Talker get logger;

  Future<T> guard<T>(String operation, Future<T> Function() block) async {
    try {
      logger.info('[$runtimeType] $operation...');
      final result = await block();
      logger.info('[$runtimeType] $operation: done!');
      return result;
    } catch (error, stack) {
      logger.error('[$runtimeType] $operation: ', error, stack);
      throw RepositoryException(error.toString(), null, error);
    }
  }
}
