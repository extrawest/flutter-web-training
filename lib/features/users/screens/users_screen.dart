import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/paginated_list_layout.dart';
import 'package:flutter_web_training/common/widgets/pagination_bar.dart';
import 'package:flutter_web_training/common/widgets/skeleton/users_list_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/users_cubit.dart';
import '../models/user.dart';
import '../repositories/users_repository.dart';
import '../widgets/user_card.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  static const _wideBreakpoint = 800.0;
  static const _maxContentWidth = 1200.0;
  static const _gridMaxExtent = 280.0;
  static const _gridAspectRatio = 0.82;
  static const _gridSpacing = 24.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UsersCubit(
        usersRepository: context.read<UsersRepository>(),
      )..fetchUsers(),
      child: BlocBuilder<UsersCubit, UsersState>(
        builder: (context, state) {
          final hasUsers = state.users.isNotEmpty;
          final isLoaded = state.status == UsersStatus.success ||
              (state.status == UsersStatus.loading && hasUsers);

          return PaginatedPageScaffold(
            appBar: AppBar(
              title: Text(LocaleKeys.users_community.tr()),
            ),
            body: PaginatedListBody(
              showInitialLoading: state.status == UsersStatus.initial ||
                  (state.status == UsersStatus.loading && !hasUsers),
              showRefreshLoading: state.status == UsersStatus.loading && hasUsers,
              isFailure: state.status == UsersStatus.failure,
              errorMessage: state.errorMessage,
              loading: const UsersListSkeleton(),
              content: isLoaded
                  ? LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > _wideBreakpoint;
                        final horizontalPadding = paginatedHorizontalPadding(
                          constraints.maxWidth,
                          maxContentWidth: _maxContentWidth,
                          minPadding: _gridSpacing,
                        );
                        final pagination = paginatedBar(
                          total: state.total,
                          currentPage: state.currentPage,
                          limit: state.limit,
                          itemsOnPage: state.users.length,
                          itemLabel: LocaleKeys.users_users_count.tr(),
                          onPageSelected: (page) =>
                              context.read<UsersCubit>().goToPage(page),
                        );

                        if (isWide) {
                          return _UsersGrid(
                            users: state.users,
                            horizontalPadding: horizontalPadding,
                            pagination: pagination,
                          );
                        }

                        return _UsersList(
                          users: state.users,
                          horizontalPadding: horizontalPadding,
                          pagination: pagination,
                        );
                      },
                    )
                  : const SizedBox.shrink(),
            ),
          );
        },
      ),
    );
  }
}

class _UsersGrid extends StatelessWidget {
  const _UsersGrid({
    required this.users,
    required this.horizontalPadding,
    required this.pagination,
  });

  final List<User> users;
  final double horizontalPadding;
  final PaginationBar? pagination;

  @override
  Widget build(BuildContext context) {
    return PaginatedScrollView(
      pagination: pagination,
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            UsersScreen._gridSpacing,
            horizontalPadding,
            UsersScreen._gridSpacing,
          ),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: UsersScreen._gridMaxExtent,
              childAspectRatio: UsersScreen._gridAspectRatio,
              crossAxisSpacing: UsersScreen._gridSpacing,
              mainAxisSpacing: UsersScreen._gridSpacing,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final user = users[index];
                return UserCard(
                  user: user,
                  onTap: () => context.push('/user/${user.id}'),
                  isGrid: true,
                );
              },
              childCount: users.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _UsersList extends StatelessWidget {
  const _UsersList({
    required this.users,
    required this.horizontalPadding,
    required this.pagination,
  });

  final List<User> users;
  final double horizontalPadding;
  final PaginationBar? pagination;

  @override
  Widget build(BuildContext context) {
    return PaginatedScrollView(
      pagination: pagination,
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 16),
          sliver: SliverList.separated(
            itemCount: users.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final user = users[index];
              return UserCard(
                user: user,
                onTap: () => context.push('/user/${user.id}'),
                isGrid: false,
              );
            },
          ),
        ),
      ],
    );
  }
}
