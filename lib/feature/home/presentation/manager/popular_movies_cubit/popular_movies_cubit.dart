import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/feature/home/data/models/popular_model.dart';
import 'package:movies_app/feature/home/data/repo/home_repo.dart';

part 'popular_movies_state.dart';

class PopularMoviesCubit extends Cubit<PopularMoviesState> {
  PopularMoviesCubit(this.homeRepo) : super(PopularMoviesInitial());
  final HomeRepo homeRepo;
  Future<void> fetchPopularMovies() async {
    emit(PopularMoviesLoading());
    var result = await homeRepo.fetchPopularMovies();
    result.fold(
      (failure) {
        emit(PopularMoviesFailure(errMessage: failure.errMessage));
      },
      (movies) {
        emit(PopularMoviesSuccess(popularList: movies));
      },
    );
  }
}
