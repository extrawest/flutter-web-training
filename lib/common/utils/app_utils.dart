import 'package:flutter_web_training/common/services/app_bootstrapper.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';
import 'package:flutter_web_training/features/app_update/mixin/app_version_mixin.dart';
import 'package:pub_semver/pub_semver.dart';

import '../assets.dart';
import '../services/credentials_loader.dart';
import '../services/logger.dart';
import 'app_flavor.dart';

Version parseAppVersion(String? literal) {
  final raw = literal?.trim();
  if (raw == null || raw.isEmpty) {
    return Version.parse(AppVersionMixin.minFallbackVersion);
  }

  final semver = (raw.startsWith('v') || raw.startsWith('V')) ? raw.substring(1) : raw;

  try {
    return Version.parse(semver);
  } catch (_) {
    return Version.parse(AppVersionMixin.minFallbackVersion);
  }
}

Future<Credentials> loadCredentials() async {
  try {
    final credentials = await CredentialsLoader(
      pathToFile: _credentialsFileForFlavor(flutterFlavor),
    ).load();
    return credentials;
  } catch (e, st) {
    await SentryService.captureException(e, st, method: 'loadCredentials');
    log.fine('loadCredentials error: $e');
    rethrow;
  }
}

String _credentialsFileForFlavor(AppFlavor flavor) {
  switch (flavor) {
    case AppFlavor.prod:
      return credentialsProdFile;
    case AppFlavor.dev:
      return credentialsDevFile;
  }
}

class EnumToString {
  String? parse(dynamic enumItem) {
    if (enumItem == null) {
      return null;
    }
    return enumItem.toString().split('.')[1];
  }

  T? fromString<T>(List<T> enumValues, String? value) {
    if (value == null) {
      return null;
    }

    return enumValues.singleWhere((enumItem) => EnumToString().parse(enumItem) == value);
  }
}

Iterable<E> indexedMap<E, T>(
  Iterable<T> items,
  E Function(int index, T item) f,
) sync* {
  var index = 0;
  for (final item in items) {
    yield f(index, item);
    index = index + 1;
  }
}
