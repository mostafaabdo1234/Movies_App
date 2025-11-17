part of 'cast_movies_cubit.dart';

sealed class CastMoviesState extends Equatable {
  const CastMoviesState();

  @override
  List<Object> get props => [];
}

final class CastMoviesInitial extends CastMoviesState {}

final class CastMoviesLoading extends CastMoviesState {}

final class CastMoviesSuccess extends CastMoviesState {
  final List<CastModel> castList;

  const CastMoviesSuccess({required this.castList});
}

final class CastMoviesFailure extends CastMoviesState {
  final String errMessage;

  const CastMoviesFailure({required this.errMessage});
}
