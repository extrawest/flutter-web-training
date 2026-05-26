// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDetail _$UserDetailFromJson(Map<String, dynamic> json) => _UserDetail(
  id: json['id'] as String,
  title: json['title'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  picture: json['picture'] as String,
  gender: json['gender'] as String,
  email: json['email'] as String,
  dateOfBirth: json['dateOfBirth'] as String,
  phone: json['phone'] as String,
  location: Location.fromJson(json['location'] as Map<String, dynamic>),
  registerDate: json['registerDate'] as String,
);

Map<String, dynamic> _$UserDetailToJson(_UserDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'picture': instance.picture,
      'gender': instance.gender,
      'email': instance.email,
      'dateOfBirth': instance.dateOfBirth,
      'phone': instance.phone,
      'location': instance.location,
      'registerDate': instance.registerDate,
    };

_Location _$LocationFromJson(Map<String, dynamic> json) => _Location(
  street: json['street'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  country: json['country'] as String,
  timezone: json['timezone'] as String,
);

Map<String, dynamic> _$LocationToJson(_Location instance) => <String, dynamic>{
  'street': instance.street,
  'city': instance.city,
  'state': instance.state,
  'country': instance.country,
  'timezone': instance.timezone,
};
