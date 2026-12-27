import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/study_progress/study_progress.dart';
import 'package:flutter_study/repositories/repository.dart';
import 'package:flutter_study/services/persistence_service.dart';
import 'package:talker/talker.dart';

abstract interface class ProgressRepository {
  StudyProgress get progress;

  Future<void> save(StudyProgress progress);
}

class ProgressRepositoryImpl extends Repository implements ProgressRepository {
  const ProgressRepositoryImpl({
    required this.logger,
    required this.persistenceService,
  });

  @override
  final Talker logger;
  final PersistenceService persistenceService;

  @override
  StudyProgress get progress => StudyProgress(
    completedLessons: _read(SPKeys.completedLessons),
    missedQuestions: _read(SPKeys.missedQuestions),
  );

  @override
  Future<void> save(StudyProgress progress) =>
      guard('Saving the progress', () async {
        await persistenceService.saveStringList(
          SPKeys.completedLessons,
          progress.completedLessons.toList(),
        );
        await persistenceService.saveStringList(
          SPKeys.missedQuestions,
          progress.missedQuestions.toList(),
        );
      });

  Set<String> _read(String key) =>
      persistenceService.getStringList(key)?.toSet() ?? const {};
}
