import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/core/utils/app_router.dart';
import 'package:movies_app/core/widgets/custom_error_message.dart';
import 'package:movies_app/core/widgets/custom_loading_indicator.dart';
import 'package:movies_app/feature/home/presentation/manager/popular_movies_cubit/popular_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/popular_item.dart';

class PopularListviewItem extends StatelessWidget {
  const PopularListviewItem({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopularMoviesCubit, PopularMoviesState>(
      builder: (context, state) {
        if (state is PopularMoviesSuccess) {
          return SizedBox(
            height: 285,
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemCount: state.popularList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: GestureDetector(
                    onTap: () {
                      final movies = GenreMoviesModel(
                        backgrImage: state.popularList[index].posterImage,
                        id: state.popularList[index].id,
                        title: state.popularList[index].originalTitle,
                        voteAverage: 0,
                        voteCount: 0,
                      );
                      GoRouter.of(
                        context,
                      ).push(AppRouter.detailsView, extra: movies);
                    },
                    child: PopularItem(popularModel: state.popularList[index]),
                  ),
                );
              },
            ),
          );
        } else if (state is PopularMoviesFailure) {
          return CustomErrorMessage(errMessage: state.errMessage);
        } else {
          return CustomLoadingIndicator();
        }
      },
    );
  }
}
