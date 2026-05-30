import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/utils/image_proxy_url.dart';
import 'package:flutter_web_training/common/widgets/skeleton/skeleton_container.dart';
import 'package:flutter_web_training/generated/generated.dart';

import '../models/user.dart';
import '../models/user_post.dart';
import 'user_avatar.dart';

class UserPostCard extends StatelessWidget {
  const UserPostCard({
    super.key,
    required this.post,
    this.author,
  });

  final UserPost post;
  final User? author;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final borderColor = colorScheme.onSurface.withValues(alpha: 0.08);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (author != null)
            _PostHeader(author: author!, publishDate: post.publishDate),
          _PostImage(imageUrl: post.image),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.text,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.45),
                ),
                if (post.tags.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _PostTags(tags: post.tags),
                ],
              ],
            ),
          ),
          Divider(height: 1, color: borderColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: _PostLikesRow(likes: post.likes),
          ),
        ],
      ),
    );
  }
}

class _PostHeader extends StatelessWidget {
  const _PostHeader({
    required this.author,
    required this.publishDate,
  });

  final User author;
  final String publishDate;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
      child: Row(
        children: [
          UserAvatar(user: author, radius: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              author.fullName,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            _formatPostDate(publishDate),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  const _PostImage({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: CachedNetworkImage(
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
      ),
    );
  }
}

class _PostTags extends StatelessWidget {
  const _PostTags({required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: tags.map((tag) {
        return ActionChip(
          label: Text('#$tag'),
          onPressed: () {},
          visualDensity: VisualDensity.compact,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: const EdgeInsets.symmetric(horizontal: 2),
        );
      }).toList(),
    );
  }
}

class _PostLikesRow extends StatelessWidget {
  const _PostLikesRow({required this.likes});

  final int likes;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasLikes = likes > 0;

    return Row(
      children: [
        Icon(
          hasLikes ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 20,
          color: hasLikes ? Colors.red.shade400 : colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 6),
        Text(
          LocaleKeys.users_likes.tr(args: ['$likes']),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: hasLikes ? colorScheme.onSurface : colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

String _formatPostDate(String dateStr) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  try {
    final date = DateTime.parse(dateStr);
    final day = date.day.toString().padLeft(2, '0');
    return '${months[date.month - 1]} $day, ${date.year}';
  } catch (_) {
    return dateStr;
  }
}
