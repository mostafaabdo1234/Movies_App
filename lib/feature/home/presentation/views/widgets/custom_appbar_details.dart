import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppbarDetails extends StatelessWidget {
  const CustomAppbarDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(onPressed: (){
          GoRouter.of(context).pop();
        }, icon: Icon(Icons.close)),
        
      ],
    );
  }
}