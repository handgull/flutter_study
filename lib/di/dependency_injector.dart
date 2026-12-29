import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_study/cubits/book/book_cubit.dart';
import 'package:flutter_study/cubits/progress/progress_cubit.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/repositories/content_repository.dart';
import 'package:flutter_study/repositories/progress_repository.dart';
import 'package:flutter_study/services/content_service.dart';
import 'package:flutter_study/services/persistence_service.dart';
import 'package:pine/pine.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talker/talker.dart';

part 'blocs.dart';
part 'providers.dart';
part 'repositories.dart';

class DependencyInjector extends StatelessWidget {
  const DependencyInjector({
    required this.preferences,
    required this.child,
    super.key,
  });

  final SharedPreferences preferences;
  final Widget child;

  @override
  Widget build(BuildContext context) => Provider<SharedPreferences>.value(
    value: preferences,
    child: DependencyInjectorHelper(
      blocs: _blocs,
      providers: _providers,
      repositories: _repositories,
      child: child,
    ),
  );
}
