import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user_post.dart';
import '../repositories/users_repository.dart';

part 'user_posts_state.dart';

class UserPostsCubit extends Cubit<UserPostsState> {
  UserPostsCubit({required this.usersRepository}) : super(const UserPostsState());

  final UsersRepository usersRepository;

  Future<void> fetchUserPosts(String userId) async {
    emit(state.copyWith(status: UserPostsStatus.loading));

    try {
      final posts = await usersRepository.getUserPosts(userId);
      emit(state.copyWith(status: UserPostsStatus.success, posts: posts));
    } catch (e) {
      emit(state.copyWith(
        status: UserPostsStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
