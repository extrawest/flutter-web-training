import 'package:dio/dio.dart';

class DummyApiInterceptor extends Interceptor {
  final String appId;

  DummyApiInterceptor({required this.appId});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['app-id'] = appId;

    super.onRequest(options, handler);
  }
}