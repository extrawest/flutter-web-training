import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/utils/route_extra_parser.dart';
import 'package:flutter_web_training/common/widgets/page_back_button.dart';
import 'package:flutter_web_training/generated/generated.dart';
import 'package:go_router/go_router.dart';

import '../models/comment.dart';
import '../widgets/comment_card.dart';

class CommentDetailScreen extends StatelessWidget {
  const CommentDetailScreen({
    super.key,
    required this.commentId,
    this.comment,
    this.embedded = false,
  });

  final String commentId;

  final Comment? comment;

  final bool embedded;

  static const maxFeedWidth = 650.0;

  @override
  Widget build(BuildContext context) {
    final comment =
        this.comment ?? commentFromRouteExtra(GoRouterState.of(context).extra);

    final body = comment == null
        ? Center(child: Text(LocaleKeys.comments_not_found.tr()))
        : _buildBody(context, comment);

    if (embedded) {
      return body;
    }

    return Scaffold(
      appBar: SubpageAppBar(title: _appBarTitle(comment)),
      body: body,
    );
  }

  String _appBarTitle(Comment? comment) {
    if (comment != null) {
      final message = comment.message;
      return message.length > 40 ? '${message.substring(0, 40)}…' : message;
    }
    return LocaleKeys.comments_comment.tr();
  }

  Widget _buildBody(BuildContext context, Comment comment) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = _horizontalPadding(constraints.maxWidth);

        return ListView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            16,
            horizontalPadding,
            24,
          ),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            CommentCard(comment: comment, marginBottom: false),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => context.push('/post/${comment.post}'),
              icon: const Icon(Icons.article_outlined),
              label: Text(LocaleKeys.comments_view_post.tr()),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => context.push('/user/${comment.owner.id}'),
              icon: const Icon(Icons.person_outline_rounded),
              label: Text(LocaleKeys.comments_view_author.tr()),
            ),
          ],
        );
      },
    );
  }

  static double _horizontalPadding(double width) {
    const minPadding = 16.0;
    final side = (width - maxFeedWidth) / 2;
    return side > minPadding ? side : minPadding;
  }
}
