import '../models/user.dart';

class PostCardAuthor {
  const PostCardAuthor({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.picture,
    this.title = '',
  });

  final String id;
  final String firstName;
  final String lastName;
  final String picture;
  final String title;

  String get fullName => '$firstName $lastName';

  User toUser() => User(
        id: id,
        title: title,
        firstName: firstName,
        lastName: lastName,
        picture: picture,
      );

  factory PostCardAuthor.fromUser(User user) => PostCardAuthor(
        id: user.id,
        title: user.title,
        firstName: user.firstName,
        lastName: user.lastName,
        picture: user.picture,
      );
}
