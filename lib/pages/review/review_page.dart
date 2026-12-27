import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_study/cubits/progress/progress_cubit.dart';
import 'package:flutter_study/extensions/chapters_extensions.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/widgets/app_back_button.dart';
import 'package:flutter_study/widgets/chapters_builder.dart';
import 'package:flutter_study/widgets/empty_state.dart';
import 'package:flutter_study/widgets/main_app_bar.dart';
import 'package:flutter_study/widgets/quiz_card.dart';
import 'package:material_ui/material_ui.dart';

@RoutePage()
class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) => ChaptersBuilder(
    builder: (context, chapters) => Scaffold(
      appBar: MainAppBar(
        leading: const AppBackButton(),
        title: context.t?.review ?? 'REVIEW',
      ),
      body: Card(
        margin: EdgeInsets.zero,
        child: SafeArea(
          top: false,
          child: _Review(
            // Read once: a right answer leaves the pile, not the screen.
            questions: chapters.missedIn(context.progressCubit.state),
          ),
        ),
      ),
    ),
  );
}

/// Asks the questions answered wrong, one at a time.
class _Review extends StatefulWidget {
  const _Review({required this.questions});

  final List<IdentifiedQuestion> questions;

  @override
  State<_Review> createState() => _ReviewState();
}

class _ReviewState extends State<_Review> {
  late final List<IdentifiedQuestion> _questions = widget.questions;
  int _index = 0;
  bool _answered = false;

  @override
  Widget build(BuildContext context) {
    final current = _questions.elementAtOrNull(_index);
    if (current == null) {
      return EmptyState(
        icon: Icons.task_alt,
        text: context.t?.reviewDone ?? 'REVIEW_DONE',
      );
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(K.pagesPadding * 2),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: K.readingWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: K.pagesPadding * 1.5,
            children: [
              Text('${_index + 1}/${_questions.length}'),
              QuizCard(
                key: ValueKey(current.id),
                question: current.question,
                onAnswered: (correct) {
                  setState(() => _answered = true);
                  unawaited(
                    context.progressCubit.answer(current.id, correct: correct),
                  );
                },
              ),
              if (_answered)
                ElevatedButton(
                  onPressed: () => setState(() {
                    _index++;
                    _answered = false;
                  }),
                  child: Text(context.t?.next ?? 'NEXT'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
