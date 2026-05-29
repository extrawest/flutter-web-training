import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/utils/image_proxy_url.dart';
import 'package:go_router/go_router.dart';

import '../cubit/user_detail_cubit.dart';
import '../repositories/users_repository.dart';
import '../widgets/user_info_tile.dart';

class UserDetailScreen extends StatelessWidget {
  final String userId;
  const UserDetailScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserDetailCubit(
        usersRepository: context.read<UsersRepository>(),
      )..fetchUserDetail(userId),
      child: Scaffold(
        appBar: AppBar(title: const Text('User Profile')),
        body: BlocBuilder<UserDetailCubit, UserDetailState>(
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
                          backgroundImage: NetworkImage(proxiedImageUrl(user.picture)),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          '${user.firstName} ${user.lastName}',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(user.gender.toUpperCase(), style: const TextStyle(color: Colors.grey)),
                        const SizedBox(height: 20),
                        const Divider(),
                        UserInfoTile(icon: Icons.email, label: 'Email', value: user.email),
                        UserInfoTile(icon: Icons.phone, label: 'Phone', value: user.phone),
                        UserInfoTile(
                          icon: Icons.location_on,
                          label: 'Location',
                          value: '${user.location.city}, ${user.location.country}',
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
}