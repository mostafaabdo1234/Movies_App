import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/core/utils/api_services.dart';
import 'package:movies_app/feature/home/data/models/cast_model.dart';
import 'package:movies_app/feature/home/data/models/details_model.dart';
import 'package:movies_app/feature/home/data/models/genre_model.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/feature/home/data/models/popular_model.dart';
import 'package:movies_app/feature/home/data/repo/home_repo.dart';

class HomeRepoImpl extends HomeRepo {
  final ApiServices apiServices;

  HomeRepoImpl(this.apiServices);
  @override
  Future<Either<Failure, List<PopularModel>>> fetchPopularMovies() async {
    try {
      var data = await apiServices.get(
        url:
            'https://api.themoviedb.org/3/movie/popular?api_key=36bf314d9864239afef17b2a09dea982',
      );
      List<PopularModel> popularList = [];
      for (var item in data['results']) {
        popularList.add(PopularModel.fromJson(item));
      }
      return right(popularList);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<GenreModel>>> fetchGenreList() async {
    try {
      var data = await apiServices.get(
        url:
            'https://api.themoviedb.org/3/genre/movie/list?api_key=36bf314d9864239afef17b2a09dea982&language=en',
      );
      final List<GenreModel> genreList = [];
      for (var genre in data['genres']) {
        genreList.add(GenreModel.fromJson(genre));
      }
      return right(genreList);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<GenreMoviesModel>>> fetchGenreMovies({
    required String id,
  }) async {
    try {
      var data = await apiServices.get(
        url:
            'https://api.themoviedb.org/3/discover/movie?api_key=36bf314d9864239afef17b2a09dea982&with_genres=$id',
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

  @override
  Future<Either<Failure, DetailsModel>> fetchDetailsMovies({
    required String id,
  }) async {
    try {
      var data = await apiServices.get(
        url:
            'https://api.themoviedb.org/3/movie/${id}?api_key=36bf314d9864239afef17b2a09dea982&append_to_response=videos',
      );
      final details = DetailsModel.fromJson(data);
      return right(details);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CastModel>>> fetchCastMovies({
    required String id,
  }) async {
    try {
      var data = await apiServices.get(
        url:
            'https://api.themoviedb.org/3/movie/${id}?api_key=36bf314d9864239afef17b2a09dea982&append_to_response=credits',
      );
      List<CastModel> castList = [];
      for (var cast in data['credits']['cast']) {
        castList.add(CastModel.fromJson(cast));
      }
      return right(castList);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
}
