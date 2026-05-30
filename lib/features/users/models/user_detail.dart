import 'package:freezed_annotation/freezed_annotation.dart';

import 'user.dart';

part 'user_detail.freezed.dart';
part 'user_detail.g.dart';

@freezed
abstract class UserDetail with _$UserDetail {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.none)
  const factory UserDetail({
    required String id,
    required String title,
    required String firstName,
    required String lastName,
    required String picture,
    required String gender,
    required String email,
    required String dateOfBirth,
    required String phone,
    required Location location,
    required String registerDate,
  }) = _UserDetail;

  factory UserDetail.fromJson(Map<String, dynamic> json) => _$UserDetailFromJson(json);
}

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

@freezed
abstract class Location with _$Location {
  // ignore: invalid_annotation_target
  @JsonSerializable(fieldRename: FieldRename.none)
  const factory Location({
    required String street,
    required String city,
    required String state,
    required String country,
    required String timezone,
  }) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);
}
