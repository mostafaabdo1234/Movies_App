part of 'genre_movies_cubit.dart';

sealed class GenreMoviesState extends Equatable {
  const GenreMoviesState();

  @override
  List<Object> get props => [];
}

final class GenreMoviesInitial extends GenreMoviesState {}

final class GenreMoviesLoading extends GenreMoviesState {}

final class GenreMoviesSuccess extends GenreMoviesState {
  final List<GenreMoviesModel> genreMoviesList;

  const GenreMoviesSuccess({required this.genreMoviesList});
}

final class GenreMoviesFailure extends GenreMoviesState {
  final String errMessage;

  const GenreMoviesFailure({required this.errMessage});
}
