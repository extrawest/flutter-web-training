import 'package:flutter/foundation.dart';

/// On Hosting images go through `/api/image-proxy` / on the local Flutter dev server use the original URL there
String proxiedImageUrl(String originalUrl) {
  if (!kIsWeb || _isLocalDevHost) {
    return originalUrl;
  }

  return '/api/image-proxy?url=${Uri.encodeComponent(originalUrl)}';
}

bool get _isLocalDevHost {
  final host = Uri.base.host.toLowerCase();
  return host == 'localhost' || host == '127.0.0.1' || host == '[::1]';
}
