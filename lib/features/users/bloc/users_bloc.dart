import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user.dart';
import '../repositories/users_repository.dart';

part 'users_event.dart';
part 'users_state.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final UsersRepository usersRepository;

  UsersBloc({required this.usersRepository}) : super(const UsersState()) {
    on<UsersFetchEvent>(_onUsersFetched);
  }

  Future<void> _onUsersFetched(
    UsersFetchEvent event,
    Emitter<UsersState> emit,
  ) async {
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
