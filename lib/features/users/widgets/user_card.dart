import 'package:flutter/material.dart';

import '../models/user.dart';

class UserCard extends StatelessWidget {
  final User user;
  final VoidCallback onTap;

  const UserCard({super.key, required this.user, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(backgroundImage: NetworkImage(user.picture)),
        title: Text(user.fullName),
        subtitle: Text(user.title),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}