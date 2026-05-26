import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user.dart';
import '../repositories/users_repository.dart';

part 'users_state.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit({required this.usersRepository}) : super(const UsersState());

  final UsersRepository usersRepository;

  Future<void> fetchUsers() async {
    emit(state.copyWith(status: UsersStatus.loading));

    try {
      final users = await usersRepository.getUsers();
      emit(state.copyWith(status: UsersStatus.success, users: users));
    } catch (e) {
      emit(state.copyWith(
        status: UsersStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
