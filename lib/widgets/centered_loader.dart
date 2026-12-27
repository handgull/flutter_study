import 'package:flutter_study/misc/constants.dart';
import 'package:material_ui/material_ui.dart';

/// A spinner centred in the available space, [message] below it if given.
class CenteredLoader extends StatelessWidget {
  const CenteredLoader({
    super.key,
    this.padding = K.pagesPadding,
    this.message,
  });

  final double padding;

  final String? message;

  @override
  Widget build(BuildContext context) {
    final message = this.message;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: message == null
            ? const CircularProgressIndicator()
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: K.contentPadding),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
      ),
    );
  }
}
