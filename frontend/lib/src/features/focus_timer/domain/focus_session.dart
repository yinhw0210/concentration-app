import 'package:freezed_annotation/freezed_annotation.dart';

part 'focus_session.freezed.dart';

@freezed
class FocusSession with _$FocusSession {
  const factory FocusSession({
    required String id,
    required Duration duration,
    required bool isCompleted,
  }) = _FocusSession;
}
