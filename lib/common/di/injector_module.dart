// ignore_for_file: avoid_classes_with_only_static_members

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_web_training/common/services/services.dart';
import 'package:flutter_web_training/common/utils/app_utils.dart';
import 'package:flutter_web_training/features/app_update/mixin/app_version_mixin.dart';
import 'package:flutter_web_training/features/web_socket/services/web_socket_service.dart';
import 'package:flutter_web_training/network/web_socket/web_socket_client.dart';
import 'package:get_it/get_it.dart';
import 'package:pub_semver/pub_semver.dart';

import '../../features/posts/services/services.dart';
import '../../features/users/services/user_api_service.dart';
import '../../network/interceptors/dummy_api_interceptor.dart';
import '../../network/network.dart';
import '../../network/refresh_token/dio_token_request_retrier.dart';

part '../../network/dio_bootstrapper.dart';

class InjectorModule {
  static GetIt locator = GetIt.asNewInstance();

  static Future<void> inject() async {
    final credentials = await loadCredentials();
    GetIt.I.registerLazySingleton<Credentials>(() => credentials);

    final literalAppVersion = await getApplicationVersion();
    final currentAppVersion = Version.parse(literalAppVersion ?? AppVersionMixin.minFallbackVersion);
    GetIt.I.registerLazySingleton<Version>(() => currentAppVersion);

    final dio = await _DioBootstrapper().setupDio(credentials: credentials);
    final webSocketClient = WebSocketClient(baseUrl: credentials.apiBaseUrl);

    locator.registerSingleton<Dio>(dio);
    locator.registerSingleton<WebSocketClient>(webSocketClient);

    locator.registerFactory<ApiClient>(
      () => ApiClientImpl(
        dio: locator(),
      ),
    );
    locator.registerFactory<UsersApiService>(
      () => UsersApiServiceImpl(locator()),
    );
    locator.registerFactory<PostsApiService>(
      () => PostsApiServiceImpl(
        locator(),
      ),
    );
    locator.registerFactory<WebSocketService>(
      () => WebSocketService(
        webSocketClient: locator(),
      ),
    );
  }
}
