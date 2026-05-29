import '../models/user.dart';

String userInitials(User user) {
  final first = user.firstName.trim();
  final last = user.lastName.trim();

  if (first.isEmpty && last.isEmpty) {
    return '?';
  }

  if (first.isNotEmpty && last.isNotEmpty) {
    return '${first[0]}${last[0]}'.toUpperCase();
  }

  final single = (first.isNotEmpty ? first : last).toUpperCase();
  return single.length >= 2 ? single.substring(0, 2) : single;
}
