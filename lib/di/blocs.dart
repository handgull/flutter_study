part of 'dependency_injector.dart';

final List<BlocProvider> _blocs = [
  BlocProvider<ChaptersCubit>(
    create: (context) {
      final cubit = ChaptersCubit(contentRepository: context.read());
      unawaited(cubit.load());
      return cubit;
    },
  ),
  BlocProvider<ProgressCubit>(
    create: (context) => ProgressCubit(progressRepository: context.read()),
  ),
];
