import 'package:sentry_flutter/sentry_flutter.dart';

class SentryService {
  SentryService._();

  static bool _enabled = false;

  static bool get isEnabled => _enabled;

  static void markEnabled() => _enabled = true;

  static Future<void> captureException(
    Object exception,
    StackTrace stackTrace, {
    required String method,
  }) async {
    if (!_enabled) {
      return;
    }

    await Sentry.captureException(
      exception,
      stackTrace: stackTrace,
      hint: Hint.withMap({'method': method}),
    );
  }
}

/// Intentionally throws — use from the debug panel to verify Sentry integration.
void triggerSentryTestError() {
  Sentry.logger.info(
    'User triggered test error',
    attributes: {'action': SentryAttribute.string('test_error')},
  );
  throw StateError('Sentry test error from debug panel');
}
