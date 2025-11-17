import 'package:flutter/material.dart';
import 'package:movies_app/feature/search/presentation/views/widgets/custom_textfield.dart';
import 'package:movies_app/feature/search/presentation/views/widgets/result_search_textfield.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextfield(),
          SizedBox(height: 25,),
          Text('Result movies',style: TextStyle(fontSize: 21),),
          SizedBox(height: 25,),
          Expanded(child: ResultSearchTextfield())
        ],
      ),
    );
  }
}