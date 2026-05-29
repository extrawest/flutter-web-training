import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/skeleton/users_list_skeleton.dart';
import 'package:go_router/go_router.dart';
import '../cubit/users_cubit.dart';
import '../repositories/users_repository.dart';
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
          elevation: 0,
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
                  final bool isWide = constraints.maxWidth > 800;

                  return Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: isWide
                          ? GridView.builder(
                        padding: const EdgeInsets.all(24),
                        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 280,
                          childAspectRatio: 0.85,
                          crossAxisSpacing: 24,
                          mainAxisSpacing: 24,
                        ),
                        itemCount: state.users.length,
                        itemBuilder: (context, index) => UserCard(
                          user: state.users[index],
                          onTap: () => context.push('/user/${state.users[index].id}'),
                          isGrid: true,
                        ),
                      )
                          : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.users.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) => UserCard(
                          user: state.users[index],
                          onTap: () => context.push('/user/${state.users[index].id}'),
                          isGrid: false,
                        ),
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}