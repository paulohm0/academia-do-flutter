import 'package:flutter/material.dart';

class AppBarCustom extends StatelessWidget implements PreferredSizeWidget {
  const AppBarCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 50,
      title: Image.asset(
        'assets/instagram_logo.png',
        height: 30,
        fit: BoxFit.contain,
        color: Colors.white,
      ),
      centerTitle: false,
      actions: [
        IconButton(
          icon: Icon(Icons.favorite_border),
          color: Colors.white,
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(Icons.message_rounded),
          color: Colors.white,
          onPressed: () {},
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
