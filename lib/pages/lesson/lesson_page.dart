import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/cubits/playground/playground_cubit.dart';
import 'package:flutter_study/extensions/chapters_extensions.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/mixins/resolution_mixin.dart';
import 'package:flutter_study/pages/lesson/widgets/lesson_content.dart';
import 'package:flutter_study/pages/lesson/widgets/playground_panel.dart';
import 'package:flutter_study/routers/app_router.gr.dart';
import 'package:flutter_study/widgets/app_back_button.dart';
import 'package:flutter_study/widgets/chapters_builder.dart';
import 'package:flutter_study/widgets/empty_state.dart';
import 'package:flutter_study/widgets/main_app_bar.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class LessonPage extends StatelessWidget {
  const LessonPage({@PathParam('id') required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context) => ChaptersBuilder(
    builder: (context, chapters) {
      final chapter = chapters.chapterOf(id);
      final lesson = chapter?.lessons.firstWhere((lesson) => lesson.id == id);
      return BlocProvider<PlaygroundCubit>(
        // The router reuses the page for another lesson: nothing of this one,
        // answers included, may survive in it.
        key: ValueKey(id),
        create: (_) => PlaygroundCubit(),
        child: Scaffold(
          appBar: MainAppBar(
            leading: AppBackButton(
              fallback: chapter == null
                  ? const HomeRoute()
                  : ChapterRoute(number: chapter.number),
            ),
            title: chapter?.title ?? '',
          ),
          body: Card(
            margin: EdgeInsets.zero,
            child: SafeArea(
              top: false,
              child: lesson == null
                  ? EmptyState(
                      icon: Icons.search_off,
                      text: context.t?.notFound ?? 'NOT_FOUND',
                    )
                  : _LessonWithPlayground(
                      content: LessonContent(
                        lesson: lesson,
                        next: chapters.lessonAfter(id),
                      ),
                    ),
            ),
          ),
        ),
      );
    },
  );
}

/// Side by side on a wide screen. On a narrow one the playground covers the
/// lesson, which stays mounted to keep its scroll and its answers.
class _LessonWithPlayground extends StatelessWidget {
  const _LessonWithPlayground({required this.content});

  final Widget content;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<PlaygroundCubit, PlaygroundState>(
        builder: (context, state) {
          final open = state is OpenPlaygroundState;
          final compact = ResolutionMixin.isCompactGlobal(context);
          // Back uncovers the lesson before leaving it.
          return PopScope(
            canPop: !(open && compact),
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) context.playgroundCubit.hide();
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: open && compact ? 0 : 1,
                  child: Offstage(
                    offstage: open && compact,
                    // Without a flex the row leaves the width unbounded.
                    child: LimitedBox(
                      maxWidth: MediaQuery.widthOf(context),
                      child: content,
                    ),
                  ),
                ),
                if (state is OpenPlaygroundState)
                  Expanded(child: PlaygroundPanel(state: state)),
              ],
            ),
          );
        },
      );
}
