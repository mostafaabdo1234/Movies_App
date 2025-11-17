import 'package:dartz/dartz.dart';
import 'package:movies_app/core/errors/failure.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';

abstract class SearchRepo {
  Future<Either<Failure,List<GenreMoviesModel>>> searchResult({required String name});
}