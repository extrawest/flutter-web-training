import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/skeleton/user_profile_skeleton.dart';
import 'package:go_router/go_router.dart';

import '../cubit/user_detail_cubit.dart';
import '../repositories/users_repository.dart';
import '../widgets/user_profile_header.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserDetailCubit(
        usersRepository: context.read<UsersRepository>(),
      )..fetchUserDetail(userId),
      child: Scaffold(
        body: BlocBuilder<UserDetailCubit, UserDetailState>(
          builder: (context, state) {
            if (state.status == UserDetailStatus.loading) {
              return const UserProfileSkeleton();
            }

            if (state.status == UserDetailStatus.failure) {
              return Center(child: Text('Error: ${state.errorMessage}'));
            }

            if (state.status == UserDetailStatus.success && state.user != null) {
              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: UserProfileHeader(
                      user: state.user!,
                      onViewPosts: () => context.push('/user/$userId/posts'),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
