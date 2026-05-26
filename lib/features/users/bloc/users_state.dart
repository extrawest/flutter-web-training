part of 'users_bloc.dart';

enum UsersStatus { initial, loading, success, failure }

class UsersState extends Equatable {
  final UsersStatus status;
  final List<User> users;
  final String? errorMessage;

  const UsersState({
    this.status = UsersStatus.initial,
    this.users = const <User>[],
    this.errorMessage,
  });

  UsersState copyWith({
    UsersStatus? status,
    List<User>? users,
    String? errorMessage,
  }) {
    return UsersState(
      status: status ?? this.status,
      users: users ?? this.users,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, users, errorMessage];

  @override
  String toString() {
    return 'UsersState { status: $status, users: ${users.length}, error: $errorMessage }';
  }
}
