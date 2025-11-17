import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/widgets/custom_error_message.dart';
import 'package:movies_app/core/widgets/custom_loading_indicator.dart';
import 'package:movies_app/feature/home/presentation/manager/genre_movies_cubit/genre_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/movie_genre_item.dart';

class MovieGenreGridview extends StatelessWidget {
  const MovieGenreGridview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenreMoviesCubit, GenreMoviesState>(
      builder: (context, state) {
        if (state is GenreMoviesSuccess) {
          return GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: state.genreMoviesList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 2.3 / 4,
            ),
            itemBuilder: (context, index) {
              return MovieGenreItem(
                genreMoviesModel: state.genreMoviesList[index],
              );
            },
          );
        } else if (state is GenreMoviesFailure) {
          return CustomErrorMessage(errMessage: state.errMessage);
        } else {
          return CustomLoadingIndicator();
        }
      },
    );
  }
}
