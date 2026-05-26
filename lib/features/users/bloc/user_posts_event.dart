part of 'user_posts_bloc.dart';

abstract class UserPostsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserPostsFetchEvent extends UserPostsEvent {
  final String userId;
  UserPostsFetchEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}
