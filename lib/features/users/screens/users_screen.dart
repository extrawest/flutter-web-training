import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/users_bloc.dart';
import '../repositories/users_repository.dart';
import '../widgets/user_card.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Wrap the screen in a BlocProvider to implement the logic
    return BlocProvider(
      create: (context) => UsersBloc(
        usersRepository: context.read<UsersRepository>(),
      )..add(UsersFetchEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Users List'),
          centerTitle: true,
        ),
        body: BlocBuilder<UsersBloc, UsersState>(
          builder: (context, state) {
            // 2. BLoC state handling
            if (state.status == UsersStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == UsersStatus.failure) {
              return Center(child: Text('Error: ${state.errorMessage}'));
            }

            if (state.status == UsersStatus.success) {
              if (state.users.isEmpty) {
                return const Center(child: Text('No users found.'));
              }

              // 3. Responsive layout using LayoutBuilder
              return LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 700) {
                    return GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 300,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: state.users.length,
                      itemBuilder: (context, index) {
                        final user = state.users[index];
                        return UserCard(
                          user: user,
                          onTap: () => context.push('/user/${user.id}'),
                        );
                      },
                    );
                  } else {
                    return ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: state.users.length,
                      itemBuilder: (context, index) {
                        final user = state.users[index];
                        return UserCard(
                          user: user,
                          onTap: () => context.push('/user/${user.id}'),
                        );
                      },
                    );
                  }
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