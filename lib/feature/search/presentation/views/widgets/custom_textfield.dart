import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/feature/search/presentation/manager/search_result_cubit/search_result_cubit.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: Colors.grey,
      onSubmitted: (value) {
        BlocProvider.of<SearchResultCubit>(
          context,
        ).fetchSearchMovies(name: value);
      },
      decoration: InputDecoration(
        fillColor: Colors.grey[900],
        filled: true,
        hintText: 'Search movies...',
        hintStyle: TextStyle(color: Colors.grey, fontSize: 18),
        prefixIcon: Icon(Icons.search),
        prefixIconColor: Colors.grey,
        enabledBorder: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey),
    );
  }
}
