import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/cubits/book/book_cubit.dart';
import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/models/book/book.dart';
import 'package:flutter_study/widgets/support/error_retry_state.dart';
import 'package:material_ui/material_ui.dart';

/// Builds with the book once it is read; until then, a loader. Every page
/// needs it: a web refresh opens any of them first.
class BookBuilder extends StatelessWidget {
  const BookBuilder({required this.builder, super.key});

  final Widget Function(BuildContext context, Book book) builder;

  @override
  Widget build(BuildContext context) => BlocBuilder<BookCubit, BookState>(
    builder: (context, state) => switch (state) {
      LoadingBookState() => const _Placeholder(
        child: Center(child: CircularProgressIndicator()),
      ),
      ErrorBookState() => _Placeholder(
        child: ErrorRetryState(
          message: context.t?.bookError ?? 'BOOK_ERROR',
          onRetry: context.bookCubit.load,
        ),
      ),
      // The name in the tab of the browser and among the recent apps.
      LoadedBookState(:final book) => Title(
        title: book.title,
        color: context.theme.primaryColor,
        child: builder(context, book),
      ),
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
