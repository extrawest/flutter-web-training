import 'package:flutter_web_training/common/cubit/paginated_list_cubit.dart';
import 'package:flutter_web_training/common/models/paginated_result.dart';

import '../models/user.dart';
import '../repositories/users_repository.dart';

class UsersCubit extends PaginatedListCubit<User> {
  UsersCubit({required this.usersRepository});

  final UsersRepository usersRepository;

  @override
  Future<PaginatedResult<User>> fetchPage(int page) =>
      usersRepository.getUsers(page: page);
}
