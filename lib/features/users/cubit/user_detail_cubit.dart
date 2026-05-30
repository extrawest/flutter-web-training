import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';

import '../models/user_detail.dart';
import '../repositories/users_repository.dart';

part 'user_detail_state.dart';

class UserDetailCubit extends Cubit<UserDetailState> {
  UserDetailCubit({required this.usersRepository}) : super(const UserDetailState());

  final UsersRepository usersRepository;

  Future<void> fetchUserDetail(String userId) async {
    emit(state.copyWith(status: UserDetailStatus.loading));

    try {
      final user = await usersRepository.getUserDetail(userId);
      emit(state.copyWith(status: UserDetailStatus.success, user: user));
    } catch (e, st) {
      log.severe('UserDetailCubit.fetchUserDetail', e, st);
      await SentryService.captureException(e, st, method: 'UserDetailCubit.fetchUserDetail');
      emit(state.copyWith(
        status: UserDetailStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
