import 'package:firebase_analytics_platform_interface/firebase_analytics_platform_interface.dart';
import 'package:firebase_analytics_web/firebase_analytics_web.dart';
import 'package:firebase_core_web/firebase_core_web.dart';
import 'package:url_strategy/url_strategy.dart';

Future<void> configureWebPlatform() async {
  FirebaseCoreWeb.registerService('analytics');
  FirebaseAnalyticsPlatform.instance = FirebaseAnalyticsWeb();
  setPathUrlStrategy();
}
