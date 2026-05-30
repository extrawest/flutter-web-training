import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/features/app_update/cubit/app_version_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:pub_semver/pub_semver.dart';

import '../../common/di/injector_module.dart';
import '../../features/comments/comments.dart';
import '../../features/posts/posts.dart';
import '../../features/users/repositories/users_repository.dart';

class RepositoriesHolder extends StatelessWidget {
  final Widget child;

  const RepositoriesHolder({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        // put your common repositories and services here
        RepositoryProvider<AppVersionCubit>(
          create: (context) => AppVersionCubit(
            currentAppVersion: GetIt.I.get<Version>(),
          ),
        ),
        RepositoryProvider<PostsRepository>(
          create: (context) => PostsRepositoryImpl(
            postsApiService: InjectorModule.locator(),
          ),
        ),
        RepositoryProvider<CommentsRepository>(
          create: (context) => CommentsRepositoryImpl(
            commentsApiService: InjectorModule.locator(),
          ),
        ),
        RepositoryProvider<UsersRepository>(
          create: (context) => UsersRepositoryImpl(
            usersApiService: InjectorModule.locator(),
          ),
        ),
      ],
      child: child,
    );
  }
}
