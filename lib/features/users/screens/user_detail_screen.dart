import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/user_detail_bloc.dart';
import '../repositories/users_repository.dart';

class UserDetailScreen extends StatelessWidget {
  final String userId;
  const UserDetailScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserDetailBloc(
        usersRepository: context.read<UsersRepository>(),
      )..add(UserDetailFetchEvent(userId)),
      child: Scaffold(
        appBar: AppBar(title: const Text('User Profile')),
        body: BlocBuilder<UserDetailBloc, UserDetailState>(
          builder: (context, state) {
            if (state.status == UserDetailStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == UserDetailStatus.failure) {
              return Center(child: Text('Error: ${state.errorMessage}'));
            }

            if (state.status == UserDetailStatus.success && state.user != null) {
              final user = state.user!;
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 70,
                          backgroundImage: NetworkImage(user.picture),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          '${user.firstName} ${user.lastName}',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(user.gender.toUpperCase(), style: const TextStyle(color: Colors.grey)),
                        const SizedBox(height: 20),
                        const Divider(),
                        _buildInfoTile(Icons.email, 'Email', user.email),
                        _buildInfoTile(Icons.phone, 'Phone', user.phone),
                        _buildInfoTile(
                          Icons.location_on,
                          'Location',
                          '${user.location.city}, ${user.location.country}',
                        ),
                        const Divider(),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: () => context.push('/user/$userId/posts'),
                            icon: const Icon(Icons.grid_view),
                            label: const Text('VIEW ALL POSTS BY USER'),
                            style: FilledButton.styleFrom(padding: const EdgeInsets.all(16)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
    );
  }
}