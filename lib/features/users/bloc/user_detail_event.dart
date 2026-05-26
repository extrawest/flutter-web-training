part of 'user_detail_bloc.dart';

abstract class UserDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserDetailFetchEvent extends UserDetailEvent {
  final String userId;
  UserDetailFetchEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}
