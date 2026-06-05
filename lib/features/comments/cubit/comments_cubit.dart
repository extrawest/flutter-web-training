import 'package:flutter_web_training/common/cubit/paginated_list_cubit.dart';
import 'package:flutter_web_training/common/models/paginated_result.dart';

import '../models/comment.dart';
import '../repositories/comments_repository.dart';

class CommentsCubit extends PaginatedListCubit<Comment> {
  CommentsCubit({required this.commentsRepository});

  final CommentsRepository commentsRepository;

  @override
  Future<PaginatedResult<Comment>> fetchPage(int page) =>
      commentsRepository.getComments(page: page);
}
