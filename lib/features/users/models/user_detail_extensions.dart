import 'user.dart';
import 'user_detail.dart';

extension UserDetailX on UserDetail {
  String get fullName => '$firstName $lastName';

  User toUser() => User(
        id: id,
        title: title,
        firstName: firstName,
        lastName: lastName,
        picture: picture,
      );
}
