import 'package:flutter/material.dart';
import 'package:flutter_web_training/features/users/models/user.dart';
import 'package:flutter_web_training/features/users/widgets/user_avatar.dart';

import '../models/comment.dart';
import '../utils/comment_date_formatter.dart';

class CommentListCard extends StatefulWidget {
  const CommentListCard({
    super.key,
    required this.comment,
    required this.onTap,
  });

  final Comment comment;
  final VoidCallback onTap;

  @override
  State<CommentListCard> createState() => _CommentListCardState();
}

class _CommentListCardState extends State<CommentListCard> {
  bool _hovered = false;

  static const _cardRadius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final comment = widget.comment;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          borderRadius: _cardRadius,
          color: colorScheme.surfaceContainerHighest,
          border: Border.all(
            color: colorScheme.onSurface.withValues(alpha: _hovered ? 0.12 : 0.08),
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: colorScheme.shadow.withValues(alpha: 0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: _cardRadius,
            hoverColor: colorScheme.primary.withValues(alpha: 0.04),
            splashColor: colorScheme.primary.withValues(alpha: 0.08),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UserAvatar(user: comment.owner, radius: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                comment.owner.fullName,
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              formatCommentDate(comment.publishDate),
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          comment.message,
                          style: textTheme.bodyLarge?.copyWith(height: 1.45),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
