import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/user_posts_cubit.dart';
import '../repositories/users_repository.dart';

class UserPostsScreen extends StatelessWidget {
  final String userId;
  const UserPostsScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserPostsCubit(usersRepository: context.read<UsersRepository>())
        ..fetchUserPosts(userId),
      child: Scaffold(
        appBar: AppBar(title: const Text('User Posts')),
        body: BlocBuilder<UserPostsCubit, UserPostsState>(
          builder: (context, state) {
            if (state.status == UserPostsStatus.loading) return const Center(child: CircularProgressIndicator());
            if (state.status == UserPostsStatus.success) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  final post = state.posts[index];
                  return ListTile(
                    leading: Image.network(post.image),
                    title: Text(post.text),
                    subtitle: Text('Likes: ${post.likes}'),
                  );
                },
              );
            }
            return const Center(child: Text('Error loading posts'));
          },
        ),
      ),
    );
  }
}