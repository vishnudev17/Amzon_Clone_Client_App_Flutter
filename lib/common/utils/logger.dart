import 'package:logger/logger.dart';

class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2, // number of method calls to show
      errorMethodCount: 5, // stacktrace for errors
      lineLength: 80, // width of output
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  static void d(dynamic message) => _logger.d(message); // Debug
  static void i(dynamic message) => _logger.i(message); // Info
  static void w(dynamic message) => _logger.w(message); // Warning

  static void e(dynamic message, {dynamic error, StackTrace? stackTrace}) =>
      _logger.e(message, error: error, stackTrace: stackTrace);
}
