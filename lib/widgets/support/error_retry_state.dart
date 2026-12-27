import 'package:flutter_study/extensions/context_utils.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:material_ui/material_ui.dart';

class ErrorRetryState extends StatelessWidget {
  const ErrorRetryState({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(K.pagesPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: K.contentPadding,
        children: [
          const Icon(Icons.error_outline, size: 48),
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.theme.textTheme.bodyLarge,
          ),
          ElevatedButton(
            onPressed: onRetry,
            child: Text(context.t?.retry ?? 'RETRY'),
          ),
        ],
      ),
    ),
  );
}
