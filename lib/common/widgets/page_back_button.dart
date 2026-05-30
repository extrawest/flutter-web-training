import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PageBackButton extends StatelessWidget {
  const PageBackButton({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).colorScheme.onSurface;

    return IconButton(
      icon: Icon(Icons.arrow_back_rounded, color: iconColor),
      onPressed: () => context.pop(),
    );
  }
}

class SubpageAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SubpageAppBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const PageBackButton(),
      automaticallyImplyLeading: false,
      title: Text(title),
    );
  }
}
