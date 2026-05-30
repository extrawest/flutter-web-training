import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/skeleton/user_post_feed_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';

import '../cubit/user_detail_cubit.dart';
import '../cubit/user_posts_cubit.dart';
import '../models/user.dart';
import '../models/user_detail.dart';
import '../repositories/users_repository.dart';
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
        appBar: SubpageAppBar(title: LocaleKeys.users_posts.tr()),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = _horizontalPadding(constraints.maxWidth);

            return BlocBuilder<UserPostsCubit, UserPostsState>(
              builder: (context, postsState) {
                if (postsState.status == UserPostsStatus.loading) {
                  return UserPostFeedSkeleton(
                    horizontalPadding: horizontalPadding,
                  );
                }

                if (postsState.status == UserPostsStatus.failure) {
                  return Center(
                    child: Text(LocaleKeys.common_error.tr(args: [postsState.errorMessage ?? ''])),
                  );
                }

                if (postsState.status == UserPostsStatus.success) {
                  if (postsState.posts.isEmpty) {
                    return Center(child: Text(LocaleKeys.users_no_posts.tr()));
                  }

                  final author = context.select<UserDetailCubit, User?>(
                    (cubit) {
                      final userState = cubit.state;
                      if (userState.status != UserDetailStatus.success ||
                          userState.user == null) {
                        return null;
                      }
                      return userState.user!.toUser();
                    },
                  );

                  return ListView.builder(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      16,
                      horizontalPadding,
                      24,
                    ),
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: postsState.posts.length,
                    itemBuilder: (context, index) {
                      return UserPostCard(
                        post: postsState.posts[index],
                        author: author,
                      );
                    },
                  );
                }

                return const SizedBox.shrink();
              },
            );
          },
        ),
      ),
    );
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - maxFeedWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}
