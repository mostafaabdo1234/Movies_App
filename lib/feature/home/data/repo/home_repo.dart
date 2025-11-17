import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/feature/home/data/models/cast_model.dart';
import 'package:movies_app/feature/home/data/models/details_model.dart';
import 'package:movies_app/feature/home/data/models/genre_model.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/feature/home/data/models/popular_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<PopularModel>>> fetchPopularMovies();
  Future<Either<Failure, List<GenreModel>>> fetchGenreList();
  Future<Either<Failure, List<GenreMoviesModel>>> fetchGenreMovies({
    required String id,
  });
  Future<Either<Failure,DetailsModel>> fetchDetailsMovies({
    required String id,
  });
  Future<Either<Failure,List<CastModel>>> fetchCastMovies({
    required String id,
  });
}
