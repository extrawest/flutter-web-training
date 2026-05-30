part of 'users_cubit.dart';

enum UsersStatus { initial, loading, success, failure }

class UsersState extends Equatable {
  final UsersStatus status;
  final List<User> users;
  final int currentPage;
  final int total;
  final int limit;
  final String? errorMessage;

  const UsersState({
    this.status = UsersStatus.initial,
    this.users = const <User>[],
    this.currentPage = 0,
    this.total = 0,
    this.limit = 20,
    this.errorMessage,
  });

  bool get hasNext => (currentPage + 1) * limit < total;

  bool get hasPrevious => currentPage > 0;

  UsersState copyWith({
    UsersStatus? status,
    List<User>? users,
    int? currentPage,
    int? total,
    int? limit,
    String? errorMessage,
  }) {
    return UsersState(
      status: status ?? this.status,
      users: users ?? this.users,
      currentPage: currentPage ?? this.currentPage,
      total: total ?? this.total,
      limit: limit ?? this.limit,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, users, currentPage, total, limit, errorMessage];
}
