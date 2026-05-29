import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_web_training/common/assets.dart';

const _flavorKey = 'FLAVOR';

/// Resolves Sentry DSN from `--dart-define=SENTRY_DSN=...` or `sentryDsn` in config JSON.
Future<String?> loadSentryDsn() async {
  const fromEnv = String.fromEnvironment('SENTRY_DSN');
  if (fromEnv.isNotEmpty) {
    return fromEnv;
  }

  const flavor = String.fromEnvironment(_flavorKey, defaultValue: 'dev');
  const path = flavor == 'prod' ? credentialsProdFile : credentialsDevFile;

  try {
    final raw = await rootBundle.loadString(path);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final dsn = json['sentryDsn'] as String?;
    if (dsn != null && dsn.isNotEmpty) {
      return dsn;
    }
  } catch (_) {
    // Config missing or invalid — Sentry stays disabled.
  }

  return null;
}
