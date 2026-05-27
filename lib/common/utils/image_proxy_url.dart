import 'package:flutter/foundation.dart';

/// proxy is served by Firebase Hosting → Cloud Function `imageProxy`
String proxiedImageUrl(String originalUrl) {
  if (!kIsWeb) {
    return originalUrl;
  }

  return '/api/image-proxy?url=${Uri.encodeComponent(originalUrl)}';
}
