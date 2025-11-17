part of 'details_movies_cubit.dart';

sealed class DetailsMoviesState extends Equatable {
  const DetailsMoviesState();

  @override
  List<Object> get props => [];
}

final class DetailsMoviesInitial extends DetailsMoviesState {}

final class DetailsMoviesLoading extends DetailsMoviesState {}

final class DetailsMoviesSuccess extends DetailsMoviesState {
  final DetailsModel detailsModel;

  const DetailsMoviesSuccess({required this.detailsModel});
}

final class DetailsMoviesFailure extends DetailsMoviesState {
  final String errMessage;
  const DetailsMoviesFailure({required this.errMessage});
}
