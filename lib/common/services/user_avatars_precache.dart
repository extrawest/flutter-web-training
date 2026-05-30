import 'package:flutter/material.dart';
import 'package:flutter_web_training/common/services/logger.dart';
import 'package:flutter_web_training/common/utils/image_proxy_url.dart';
import 'package:flutter_web_training/features/users/repositories/users_repository.dart';

/// First Community page avatars
const int firstPageUsersLimit = 20;

/// Fetches the first users page
Future<void> precacheFirstPageUserAvatars({
  required BuildContext context,
  required UsersRepository usersRepository,
}) async {
  try {
    final result = await usersRepository.getUsers(
      page: 0,
      limit: firstPageUsersLimit,
    );

    final pictures = result.items
        .map((user) => user.picture)
        .where((url) => url.isNotEmpty);

    await Future.wait(
      pictures.map(
        (url) => precacheImage(
          NetworkImage(proxiedImageUrl(url)),
          context,
        ),
      ),
    );
  } catch (e, st) {
    log.severe('precacheFirstPageUserAvatars', e, st);
  }
}
