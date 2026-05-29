import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/skeleton/users_list_skeleton.dart';
import 'package:go_router/go_router.dart';

import '../cubit/users_cubit.dart';
import '../models/user.dart';
import '../repositories/users_repository.dart';
import '../users_list_layout.dart';
import '../widgets/user_card.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UsersCubit(
        usersRepository: context.read<UsersRepository>(),
      )..fetchUsers(),
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: AppBar(
          title: const Text('Community'),
        ),
        body: BlocBuilder<UsersCubit, UsersState>(
          builder: (context, state) {
            if (state.status == UsersStatus.loading) {
              return const UsersListSkeleton();
            }

            if (state.status == UsersStatus.failure) {
              return Center(child: Text('Error: ${state.errorMessage}'));
            }

            if (state.status == UsersStatus.success) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > UsersListLayout.wideBreakpoint;

                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: UsersListLayout.maxContentWidth,
                      ),
                      child: isWide
                          ? _UsersGrid(users: state.users)
                          : _UsersList(users: state.users),
                    ),
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _UsersGrid extends StatelessWidget {
  const _UsersGrid({required this.users});

  final List<User> users;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(UsersListLayout.gridSpacing),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: UsersListLayout.gridMaxCrossAxisExtent,
        childAspectRatio: UsersListLayout.gridChildAspectRatio,
        crossAxisSpacing: UsersListLayout.gridSpacing,
        mainAxisSpacing: UsersListLayout.gridSpacing,
      ),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return UserCard(
          user: user,
          onTap: () => context.push('/user/${user.id}'),
          isGrid: true,
        );
      },
    );
  }
}

class _UsersList extends StatelessWidget {
  const _UsersList({required this.users});

  final List<User> users;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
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
    );
  }
}
