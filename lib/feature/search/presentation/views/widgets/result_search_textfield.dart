import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/widgets/custom_error_message.dart';
import 'package:movies_app/core/widgets/custom_loading_indicator.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/movie_genre_item.dart';
import 'package:movies_app/feature/search/presentation/manager/search_result_cubit/search_result_cubit.dart';

class ResultSearchTextfield extends StatelessWidget {
  const ResultSearchTextfield({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchResultCubit, SearchResultState>(
      builder: (context, state) {
        if (state is SearchResultSuccess) {
          return GridView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: state.genreMovies.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2.1 / 4,
            ),
            itemBuilder: (context, index) {
              return MovieGenreItem(genreMoviesModel: state.genreMovies[index]);
            },
          );
        } else if (state is SearchResultFailure) {
          return CustomErrorMessage(errMessage: state.errMessage);
        } else if (state is SearchResultLoading) {
          return CustomLoadingIndicator();
        } else if (state is SearchResultInitial) {
          return Center(
            child: Text(
              'Get the movie,search now',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          );
        } else {
          return Center(
            child: Text(
              'Not found',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          );
        }
      },
    );
  }
}
