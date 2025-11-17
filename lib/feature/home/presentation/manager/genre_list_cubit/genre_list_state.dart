part of 'genre_list_cubit.dart';

sealed class GenreListState extends Equatable {
  const GenreListState();

  @override
  List<Object> get props => [];
}

final class GenreListInitial extends GenreListState {}

final class GenreListLoading extends GenreListState {}

final class GenreListSuccess extends GenreListState {
  final List<GenreModel> genreList;

  const GenreListSuccess({required this.genreList});
}

final class GenreListFailure extends GenreListState {
  final String errMessage;

  const GenreListFailure({required this.errMessage});
}
