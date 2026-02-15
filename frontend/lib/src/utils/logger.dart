import 'package:flutter/foundation.dart';

class Logger {
  Logger._();

  static void info(String message) {
    debugPrint('[INFO] $message');
  }

  static void error(String message) {
    debugPrint('[ERROR] $message');
  }
}
