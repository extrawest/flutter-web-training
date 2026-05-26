import 'dart:io';

Future<bool> lookupHostConnectivity({
  required String testConnectionHost,
  required String appUrlDomain,
  required Duration timeout,
}) async {
  var hasInternet = false;

  try {
    final lookupResultByTestHost =
        await InternetAddress.lookup(Uri.parse(testConnectionHost).host).timeout(timeout);
    hasInternet = lookupResultByTestHost.isNotEmpty && lookupResultByTestHost[0].rawAddress.isNotEmpty;
  } catch (_) {
    hasInternet = false;
  }

  if (hasInternet) {
    return hasInternet;
  }

  try {
    final lookupResultProjectHost =
        await InternetAddress.lookup(Uri.parse(appUrlDomain).host).timeout(timeout);
    hasInternet = lookupResultProjectHost.isNotEmpty && lookupResultProjectHost[0].rawAddress.isNotEmpty;
  } catch (_) {
    hasInternet = false;
  }

  return hasInternet;
}
