import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user_post.dart';
import '../repositories/users_repository.dart';

part 'user_posts_event.dart';
part 'user_posts_state.dart';

class UserPostsBloc extends Bloc<UserPostsEvent, UserPostsState> {
  final UsersRepository usersRepository;

  UserPostsBloc({required this.usersRepository}) : super(const UserPostsState()) {
    on<UserPostsFetchEvent>(_onUserPostsFetched);
  }

  Future<void> _onUserPostsFetched(UserPostsFetchEvent event, Emitter<UserPostsState> emit) async {
    emit(state.copyWith(status: UserPostsStatus.loading));
    try {
      final posts = await usersRepository.getUserPosts(event.userId);
      emit(state.copyWith(status: UserPostsStatus.success, posts: posts));
    } catch (e) {
      emit(state.copyWith(status: UserPostsStatus.failure, errorMessage: e.toString()));
    }
  }
}
