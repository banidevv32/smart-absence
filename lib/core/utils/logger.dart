import 'dart:developer' as developer;

class Logger {
  static const String _name = 'SmartAbsence';

  static void info(String message, {String? tag}) {
    developer.log(
      message,
      name: _name,
      level: 800, // INFO level
      time: DateTime.now(),
    );
  }

  static void warning(String message, {String? tag}) {
    developer.log(
      message,
      name: _name,
      level: 900, // WARNING level
      time: DateTime.now(),
    );
  }

  static void error(String message,
      {String? tag, Object? error, StackTrace? stackTrace}) {
    developer.log(
      message,
      name: _name,
      level: 1000, // ERROR level
      time: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void debug(String message, {String? tag}) {
    developer.log(
      message,
      name: _name,
      level: 500, // DEBUG level
      time: DateTime.now(),
    );
  }
}
