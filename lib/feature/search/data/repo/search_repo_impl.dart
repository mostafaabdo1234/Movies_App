import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/core/utils/api_services.dart';
import 'package:movies_app/feature/search/data/repo/search_repo.dart';

class SearchRepoImpl extends SearchRepo {
  final ApiServices apiServices;

  SearchRepoImpl(this.apiServices);
  @override
  Future<Either<Failure, List<GenreMoviesModel>>> searchResult({
    required String name,
  }) async {
    try {
      var data = await apiServices.get(
        url:
            'https://api.themoviedb.org/3/search/multi?api_key=36bf314d9864239afef17b2a09dea982&query=$name',
      );
      List<GenreMoviesModel> genreMoviesList = [];
      for (var genre in data['results']) {
        genreMoviesList.add(GenreMoviesModel.fromJson(genre));
      }
      return right(genreMoviesList);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
}
