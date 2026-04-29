import 'dart:developer' as dev;
import 'package:flutter_bloc/flutter_bloc.dart';

class MyBlocObserver extends BlocObserver {
  static const _tag = 'BLOC';

  void _log(String title, String message) {
    dev.log('''
╔══════════════════════════════════════════════
║ $title
╟──────────────────────────────────────────────
║ $message
╚══════════════════════════════════════════════
''', name: _tag);
  }

  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    _log('🟢 On_CREATE', '${bloc.runtimeType}');
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    _log('📥 On_EVENT', '${bloc.runtimeType}\nEvent: $event');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    _log('🔄 On_CHANGE', '${bloc.runtimeType}\n$change');
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    _log('🚀 On_TRANSITION', '${bloc.runtimeType}\n$transition');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    _log('🔴 On_ERROR', '${bloc.runtimeType}\nError: $error');
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    _log('⚫ On_CLOSE', '${bloc.runtimeType}');
  }
}
