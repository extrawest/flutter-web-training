import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/utils/image_proxy_url.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';
import 'package:flutter_web_training/features/users/models/user.dart';
import 'package:flutter_web_training/features/users/widgets/user_avatar.dart';
import 'package:flutter_web_training/generated/generated.dart';

import '../models/post.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.onTap,
    this.isGrid = true,
  });

  final Post post;
  final VoidCallback onTap;
  final bool isGrid;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _hovered = false;

  static const _cardRadius = BorderRadius.all(Radius.circular(16));

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.02 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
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
                      color: colorScheme.shadow.withValues(alpha: 0.14),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          clipBehavior: Clip.antiAlias,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: widget.onTap,
              hoverColor: colorScheme.primary.withValues(alpha: 0.04),
              splashColor: colorScheme.primary.withValues(alpha: 0.08),
              child: widget.isGrid
                  ? _GridCardContent(post: widget.post)
                  : _ListCardContent(post: widget.post),
            ),
          ),
        ),
      ),
    );
  }
}

class _GridCardContent extends StatelessWidget {
  const _GridCardContent({required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 10,
          child: _PostThumbnail(imageUrl: post.image),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.text,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                      ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),
                _PostMetaRow(post: post),
                const SizedBox(height: 10),
                const _ViewPostAction(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ListCardContent extends StatelessWidget {
  const _ListCardContent({required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 96,
              height: 72,
              child: _PostThumbnail(imageUrl: post.image),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  post.text,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                _PostMetaRow(post: post),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}

class _PostThumbnail extends StatelessWidget {
  const _PostThumbnail({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: proxiedImageUrl(imageUrl),
      fit: BoxFit.cover,
      fadeInDuration: Duration.zero,
      placeholder: (_, _) => const SkeletonContainer(
        borderRadius: BorderRadius.zero,
      ),
      errorWidget: (_, _, _) => ColoredBox(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: Icon(
          Icons.image_not_supported_outlined,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _PostMetaRow extends StatelessWidget {
  const _PostMetaRow({required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        UserAvatar(user: post.owner, radius: 14),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            post.owner.fullName,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Icon(
          post.likes > 0 ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 16,
          color: post.likes > 0 ? Colors.red.shade400 : colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 4),
        Text(
          '${post.likes}',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

class _ViewPostAction extends StatelessWidget {
  const _ViewPostAction();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.article_outlined,
          size: 16,
          color: colorScheme.primary.withValues(alpha: 0.8),
        ),
        const SizedBox(width: 6),
        Text(
          LocaleKeys.posts_view_post.tr(),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colorScheme.primary.withValues(alpha: 0.85),
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }
}
