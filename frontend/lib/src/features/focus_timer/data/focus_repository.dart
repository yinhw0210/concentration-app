import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/focus_session.dart';

part 'focus_repository.g.dart';

abstract interface class FocusRepository {
  Future<FocusSession?> getCurrentSession();

  Future<FocusSession> startSession(Duration duration);
}

class FocusRepositoryMock implements FocusRepository {
  FocusSession? _currentSession;

  @override
  Future<FocusSession?> getCurrentSession() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _currentSession;
  }

  @override
  Future<FocusSession> startSession(Duration duration) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));

    final session = FocusSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      duration: duration,
      isCompleted: false,
    );

    _currentSession = session;
    return session;
  }
}

@riverpod
FocusRepository focusRepository(Ref ref) {
  return FocusRepositoryMock();
}
