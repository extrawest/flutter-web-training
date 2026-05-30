import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/services/sentry_service.dart';

import '../models/user.dart';
import '../repositories/users_repository.dart';

part 'users_state.dart';

class UsersCubit extends Cubit<UsersState> {
  UsersCubit({required this.usersRepository}) : super(const UsersState());

  final UsersRepository usersRepository;

  static const _pageSize = 20;

  Future<void> fetchUsers({int page = 0}) async {
    emit(state.copyWith(status: UsersStatus.loading, currentPage: page));

    try {
      final result = await usersRepository.getUsers(
        page: page,
        limit: _pageSize,
      );
      emit(
        state.copyWith(
          status: UsersStatus.success,
          users: result.items,
          currentPage: result.page,
          total: result.total,
          limit: result.limit,
        ),
      );
    } catch (e, st) {
      await SentryService.captureException(e, st, method: 'UsersCubit.fetchUsers');
      emit(
        state.copyWith(
          status: UsersStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void nextPage() {
    if (!state.hasNext || state.status == UsersStatus.loading) {
      return;
    }
    fetchUsers(page: state.currentPage + 1);
  }

  void previousPage() {
    if (!state.hasPrevious || state.status == UsersStatus.loading) {
      return;
    }
    fetchUsers(page: state.currentPage - 1);
  }
}
