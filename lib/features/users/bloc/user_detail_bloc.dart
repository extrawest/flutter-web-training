import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user_detail.dart';
import '../repositories/users_repository.dart';

part 'user_detail_event.dart';
part 'user_detail_state.dart';

class UserDetailBloc extends Bloc<UserDetailEvent, UserDetailState> {
  final UsersRepository usersRepository;

  UserDetailBloc({required this.usersRepository}) : super(const UserDetailState()) {
    on<UserDetailFetchEvent>(_onUserDetailFetched);
  }

  Future<void> _onUserDetailFetched(UserDetailFetchEvent event, Emitter<UserDetailState> emit) async {
    emit(state.copyWith(status: UserDetailStatus.loading));
    try {
      final user = await usersRepository.getUserDetail(event.userId);
      emit(state.copyWith(status: UserDetailStatus.success, user: user));
    } catch (e) {
      emit(state.copyWith(status: UserDetailStatus.failure, errorMessage: e.toString()));
    }
  }
}
