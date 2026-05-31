import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/generated/generated.dart';

import 'pagination_bar.dart';

double paginatedHorizontalPadding(
  double width, {
  required double maxContentWidth,
  double minPadding = 16,
}) {
  final side = (width - maxContentWidth) / 2;
  return side > minPadding ? side : minPadding;
}

PaginationBar? paginatedBar({
  required int total,
  required int currentPage,
  required int limit,
  required int itemsOnPage,
  required String itemLabel,
  required ValueChanged<int> onPageSelected,
}) {
  if (total <= 0) {
    return null;
  }

  return PaginationBar(
    currentPage: currentPage,
    totalItems: total,
    pageSize: limit,
    itemsOnPage: itemsOnPage,
    itemLabel: itemLabel,
    onPageSelected: onPageSelected,
  );
}

class PaginatedListBody extends StatelessWidget {
  const PaginatedListBody({
    super.key,
    required this.showInitialLoading,
    required this.showRefreshLoading,
    required this.isFailure,
    required this.errorMessage,
    required this.loading,
    required this.content,
    this.empty,
  });

  final bool showInitialLoading;
  final bool showRefreshLoading;
  final bool isFailure;
  final String? errorMessage;
  final Widget loading;
  final Widget content;
  final Widget? empty;

  @override
  Widget build(BuildContext context) {
    if (showInitialLoading) {
      return loading;
    }

    if (isFailure) {
      return Center(
        child: Text(LocaleKeys.common_error.tr(args: [errorMessage ?? ''])),
      );
    }

    if (empty != null) {
      return empty!;
    }

    if (showRefreshLoading) {
      return loading;
    }

    return content;
  }
}

class PaginatedFeedScrollView extends StatelessWidget {
  const PaginatedFeedScrollView({
    super.key,
    required this.sliver,
    this.pagination,
    this.maxContentWidth = 650,
    this.minHorizontalPadding = 16,
    this.padding = const EdgeInsets.fromLTRB(0, 16, 0, 16),
  });

  final Widget sliver;
  final PaginationBar? pagination;
  final double maxContentWidth;
  final double minHorizontalPadding;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = paginatedHorizontalPadding(
          constraints.maxWidth,
          maxContentWidth: maxContentWidth,
          minPadding: minHorizontalPadding,
        );

        return PaginatedScrollView(
          pagination: pagination,
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding + padding.left,
                padding.top,
                horizontalPadding + padding.right,
                padding.bottom,
              ),
              sliver: sliver,
            ),
          ],
        );
      },
    );
  }
}
