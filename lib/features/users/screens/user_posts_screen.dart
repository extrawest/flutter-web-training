import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/skeleton/posts_list_skeleton.dart';
import '../cubit/user_posts_cubit.dart';
import '../repositories/users_repository.dart';
import '../widgets/user_post_card.dart';

class UserPostsScreen extends StatelessWidget {
  final String userId;
  const UserPostsScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserPostsCubit(
        usersRepository: context.read<UsersRepository>(),
      )..fetchUserPosts(userId),
      child: Scaffold(
        appBar: AppBar(title: const Text('User Posts')),
        body: BlocBuilder<UserPostsCubit, UserPostsState>(
          builder: (context, state) {
            if (state.status == UserPostsStatus.loading) {
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: const PostsListSkeleton(),
                ),
              );
            }

            if (state.status == UserPostsStatus.success) {
              if (state.posts.isEmpty) {
                return const Center(child: Text('This user has no posts yet.'));
              }

              return Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(24),
                    itemCount: state.posts.length,
                    itemBuilder: (context, index) => UserPostCard(post: state.posts[index]),
                  ),
                ),
              );
            }
            return const Center(child: Text('Error loading posts'));
          },
        ),
      ),
    );
  }
}