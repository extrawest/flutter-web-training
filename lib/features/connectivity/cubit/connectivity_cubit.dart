import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/credentials_loader.dart';
import 'package:flutter_web_training/features/connectivity/cubit/connectivity_host_lookup.dart';

part 'connectivity_state.dart';

const _testConnectionHost = 'https://www.google.com';
const networkLookUpTimeout = Duration(seconds: 20);

class ConnectivityCubit extends Cubit<ConnectivityState> {
  final Credentials credentials;

  late final StreamSubscription<void> _connectionSubscription;

  ConnectivityCubit({required this.credentials}) : super(const ConnectivityState()) {
    _initializeConnectionSubscription();
  }

  void _initializeConnectionSubscription() {
    _connectionSubscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      if (results.contains(ConnectivityResult.none)) {
        emit(state.copyWith(status: ConnectivityStatus.noConnection));
      } else {
        _checkConnection();
      }
    });
  }

  Future<void> _checkConnection() async {
    try {
      emit(state.copyWith(status: ConnectivityStatus.loading));
      final hasConnection = await _checkConnectionByHost(credentials.apiBaseUrl);
      emit(state.copyWith(status: hasConnection ? ConnectivityStatus.hasConnection : ConnectivityStatus.noConnection));
    } catch (_) {
      emit(state.copyWith(status: ConnectivityStatus.noConnection));
    }
  }

  Future<bool> _checkConnectionByHost(String appUrlDomain) {
    return lookupHostConnectivity(
      testConnectionHost: _testConnectionHost,
      appUrlDomain: appUrlDomain,
      timeout: networkLookUpTimeout,
    );
  }

  @override
  Future<void> close() {
    _connectionSubscription.cancel();
    return super.close();
  }
}
