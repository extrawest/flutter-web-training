import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    } catch (e) {
      emit(state.copyWith(
        status: UserDetailStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
