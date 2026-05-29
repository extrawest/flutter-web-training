import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/skeleton/user_post_feed_skeleton.dart';

import '../cubit/user_detail_cubit.dart';
import '../cubit/user_posts_cubit.dart';
import '../repositories/users_repository.dart';
import '../widgets/post_card_author.dart';
import '../widgets/user_post_card.dart';

class UserPostsScreen extends StatelessWidget {
  const UserPostsScreen({super.key, required this.userId});

  final String userId;

  static const maxFeedWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => UserDetailCubit(
            usersRepository: context.read<UsersRepository>(),
          )..fetchUserDetail(userId),
        ),
        BlocProvider(
          create: (context) => UserPostsCubit(
            usersRepository: context.read<UsersRepository>(),
          )..fetchUserPosts(userId),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Posts')),
        body: BlocBuilder<UserPostsCubit, UserPostsState>(
          builder: (context, postsState) {
            if (postsState.status == UserPostsStatus.loading) {
              return _centeredFeed(const UserPostFeedSkeleton());
            }

            if (postsState.status == UserPostsStatus.failure) {
              return Center(child: Text('Error: ${postsState.errorMessage}'));
            }

            if (postsState.status == UserPostsStatus.success) {
              if (postsState.posts.isEmpty) {
                return const Center(child: Text('This user has no posts yet.'));
              }

              final author = context.select<UserDetailCubit, PostCardAuthor?>(
                (cubit) {
                  final userState = cubit.state;
                  if (userState.status != UserDetailStatus.success ||
                      userState.user == null) {
                    return null;
                  }
                  final user = userState.user!;
                  return PostCardAuthor(
                    id: user.id,
                    title: user.title,
                    firstName: user.firstName,
                    lastName: user.lastName,
                    picture: user.picture,
                  );
                },
              );

              return _centeredFeed(
                ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  itemCount: postsState.posts.length,
                  itemBuilder: (context, index) {
                    return UserPostCard(
                      post: postsState.posts[index],
                      author: author,
                    );
                  },
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _centeredFeed(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxFeedWidth),
        child: child,
      ),
    );
  }
}
