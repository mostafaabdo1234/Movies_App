import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/utils/app_router.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/custom_image.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/movie_rating.dart';

class MovieGenreItem extends StatelessWidget {
  const MovieGenreItem({super.key, required this.genreMoviesModel});
final GenreMoviesModel genreMoviesModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(AppRouter.detailsView,extra: genreMoviesModel);
      },
      child: Column(
        children: [
          CustomImage(image: genreMoviesModel.backgrImage??'',),
          SizedBox(height: 10),
          SizedBox(
            width: 155,
            child: Text(
              genreMoviesModel.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
            ),
          ),
          SizedBox(height: 5),
          MovieRating(genreMoviesModel: genreMoviesModel,),
        ],
      ),
    );
  }
}
