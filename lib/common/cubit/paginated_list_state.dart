import 'package:equatable/equatable.dart';

enum PaginatedStatus { initial, loading, success, failure }

class PaginatedListState<T> extends Equatable {
  const PaginatedListState({
    this.status = PaginatedStatus.initial,
    this.items = const [],
    this.currentPage = 0,
    this.total = 0,
    this.limit = 20,
    this.errorMessage,
  });

  final PaginatedStatus status;
  final List<T> items;
  final int currentPage;
  final int total;
  final int limit;
  final String? errorMessage;

  PaginatedListState<T> copyWith({
    PaginatedStatus? status,
    List<T>? items,
    int? currentPage,
    int? total,
    int? limit,
    String? errorMessage,
  }) {
    return PaginatedListState<T>(
      status: status ?? this.status,
      items: items ?? this.items,
      currentPage: currentPage ?? this.currentPage,
      total: total ?? this.total,
      limit: limit ?? this.limit,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, currentPage, total, limit, errorMessage];
}
