import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/utils/image_proxy_url.dart';

import '../models/user_post.dart';

class UserPostCard extends StatelessWidget {
  final UserPost post;

  const UserPostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              proxiedImageUrl(post.image),
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: Colors.grey[300]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.text,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.4),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(Icons.favorite, size: 20, color: Colors.red[400]),
                    const SizedBox(width: 6),
                    Text(
                      '${post.likes} Likes',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    Text(
                      _formatDate(post.publishDate),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                if (post.tags.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: post.tags.map((tag) => Chip(
                      label: Text('#$tag', style: const TextStyle(fontSize: 11)),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    )).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateStr) {
    try {
      final date = DateTime.parse(dateStr);
      return '${date.day}/${date.month}/${date.year}';
    } catch (_) {
      return dateStr;
    }
  }
}