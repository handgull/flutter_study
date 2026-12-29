part of 'dependency_injector.dart';

final List<BlocProvider> _blocs = [
  BlocProvider<BookCubit>(
    create: (context) {
      final cubit = BookCubit(contentRepository: context.read());
      unawaited(cubit.load());
      return cubit;
    },
  ),
  BlocProvider<ProgressCubit>(
    create: (context) => ProgressCubit(progressRepository: context.read()),
  ),
];
