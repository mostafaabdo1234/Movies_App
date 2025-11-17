import 'package:flutter/material.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/cast_item_listview.dart';

class SimilarCast extends StatelessWidget {
  const SimilarCast({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Cast', style: TextStyle(fontSize: 25)),
        SizedBox(height: 15),
        CastItemListview(),
      ],
    );
  }
}
