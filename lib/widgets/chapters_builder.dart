import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/cubits/chapters/chapters_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/models/chapter/chapter.dart';
import 'package:flutter_study/widgets/centered_loader.dart';
import 'package:flutter_study/widgets/support/error_retry_state.dart';
import 'package:material_ui/material_ui.dart';

/// Builds with the chapters once they are read; until then, a loader. Every
/// page needs it: a web refresh opens any of them first.
class ChaptersBuilder extends StatelessWidget {
  const ChaptersBuilder({required this.builder, super.key});

  final Widget Function(BuildContext context, List<Chapter> chapters) builder;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ChaptersCubit, ChaptersState>(
        builder: (context, state) => switch (state) {
          LoadingChaptersState() => const _Placeholder(child: CenteredLoader()),
          ErrorChaptersState() => _Placeholder(
            child: ErrorRetryState(
              message: context.t?.chaptersError ?? 'CHAPTERS_ERROR',
              onRetry: context.chaptersCubit.load,
            ),
          ),
          LoadedChaptersState(:final chapters) => builder(context, chapters),
        },
      );
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      Scaffold(backgroundColor: Colors.white, body: child);
}
