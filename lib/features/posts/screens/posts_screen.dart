import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_training/generated/generated.dart';

import '../bloc/posts_bloc.dart';
import '../widgets/posts_list.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(LocaleKeys.nav_posts.tr())),
      body: BlocProvider(
        create: (_) => PostBloc(postsRepository: RepositoryProvider.of(context))
          ..add(const PostsFetchPageEvent(0)),
        child: const SizedBox.expand(child: PostsList()),
      ),
    );
  }
}
