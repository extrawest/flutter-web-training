import 'package:flutter_web_training/common/cubit/paginated_list_cubit.dart';
import 'package:flutter_web_training/common/models/paginated_result.dart';

import '../models/post.dart';
import '../repositories/posts_repository.dart';

class PostsCubit extends PaginatedListCubit<Post> {
  PostsCubit({required this.postsRepository});

  final PostsRepository postsRepository;

  @override
  Future<PaginatedResult<Post>> fetchPage(int page) =>
      postsRepository.getPosts(page: page);
}
