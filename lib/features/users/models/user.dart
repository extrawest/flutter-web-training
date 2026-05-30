import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.none)
  const factory User({
    required String id,
    required String title,
    required String firstName,
    required String lastName,
    required String picture,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        firstName: json['firstName'] as String? ?? '',
        lastName: json['lastName'] as String? ?? '',
        picture: json['picture'] as String? ?? '',
      );
}

extension UserX on User {
  String get fullName => '$firstName $lastName';
}