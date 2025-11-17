import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/utils/app_router.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Movies App',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Opacity(
          opacity: 0.8,
          child: IconButton(
            onPressed: () {
              GoRouter.of(context).push(AppRouter.searchView);
            },
            icon: Icon(Icons.search, size: 31),
          ),
        ),
      ],
    );
  }
}
