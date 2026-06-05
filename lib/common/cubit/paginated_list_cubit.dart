import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/paginated_result.dart';
import '../services/logger.dart';
import '../services/sentry_service.dart';
import 'paginated_list_state.dart';

abstract class PaginatedListCubit<T> extends Cubit<PaginatedListState<T>> {
  PaginatedListCubit() : super(PaginatedListState<T>());

  Future<PaginatedResult<T>> fetchPage(int page);

  Future<void> load({int page = 0}) async {
    emit(state.copyWith(status: PaginatedStatus.loading));

    try {
      final result = await fetchPage(page);
      emit(
        state.copyWith(
          status: PaginatedStatus.success,
          items: result.items,
          currentPage: result.page,
          total: result.total,
          limit: result.limit,
        ),
      );
    } catch (e, st) {
      log.severe('$runtimeType.load', e, st);
      await SentryService.captureException(e, st, method: '$runtimeType.load');
      emit(
        state.copyWith(
          status: PaginatedStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void goToPage(int page) {
    if (page < 0 ||
        page == state.currentPage ||
        state.status == PaginatedStatus.loading) {
      return;
    }
    if (page > _lastPageIndex) {
      return;
    }
    load(page: page);
  }

  int get _lastPageIndex {
    if (state.limit <= 0 || state.total <= 0) {
      return 0;
    }
    return (state.total - 1) ~/ state.limit;
  }
}
