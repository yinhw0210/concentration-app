import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/focus_repository.dart';
import '../domain/focus_session.dart';

part 'focus_controller.g.dart';

@riverpod
class FocusController extends _$FocusController {
  @override
  FutureOr<FocusSession?> build() async {
    final repository = ref.watch(focusRepositoryProvider);
    return repository.getCurrentSession();
  }

  Future<void> startFocus({
    Duration duration = const Duration(minutes: 25),
  }) async {
    final repository = ref.read(focusRepositoryProvider);
    state = const AsyncLoading();

    state = await AsyncValue.guard(() => repository.startSession(duration));
  }
}
