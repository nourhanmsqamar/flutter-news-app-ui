import 'package:flutter/material.dart';

class custom_app_bar extends StatelessWidget implements PreferredSizeWidget {
  const custom_app_bar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.grey.shade200,
      leadingWidth: 45,
      leading: Padding(
        padding: const EdgeInsets.only(left: 4),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.menu),
        ),
      ),
      actions: [
        CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.search),
        ),
        SizedBox(width: 6),
        CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.notifications),
        ),
      ],
    );
  }


  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}