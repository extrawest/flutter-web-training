import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/common/widgets/skeleton/user_profile_skeleton.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../cubit/user_detail_cubit.dart';
import '../models/user_detail.dart';
import '../repositories/users_repository.dart';
import '../widgets/user_profile_header.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({
    super.key,
    required this.userId,
    this.embedded = false,
  });

  final String userId;

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserDetailCubit(
        usersRepository: context.read<UsersRepository>(),
      )..fetchUserDetail(userId),
      child: BlocBuilder<UserDetailCubit, UserDetailState>(
        builder: (context, state) {
          if (embedded) {
            return _buildBody(context, state);
          }
          return Scaffold(
            appBar: SubpageAppBar(title: _appBarTitle(state)),
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  String _appBarTitle(UserDetailState state) {
    if (state.status == UserDetailStatus.success && state.user != null) {
      return state.user!.fullName;
    }
    return LocaleKeys.users_profile.tr();
  }

  Widget _buildBody(BuildContext context, UserDetailState state) {
    if (state.status == UserDetailStatus.loading) {
      return const UserProfileSkeleton();
    }

    if (state.status == UserDetailStatus.failure) {
      return Center(
        child: Text(LocaleKeys.common_error.tr(args: [state.errorMessage ?? ''])),
      );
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
  }
}
