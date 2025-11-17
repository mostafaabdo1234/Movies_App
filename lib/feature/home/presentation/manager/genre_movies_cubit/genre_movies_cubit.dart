import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/feature/home/data/repo/home_repo.dart';

part 'genre_movies_state.dart';

class GenreMoviesCubit extends Cubit<GenreMoviesState> {
  GenreMoviesCubit(this.homeRepo) : super(GenreMoviesInitial());
  final HomeRepo homeRepo;
  Future<void> fetchGenreMovies({required String id}) async {
    emit(GenreMoviesLoading());
    var result = await homeRepo.fetchGenreMovies(id: id);
    result.fold(
      (failure) {
        emit(GenreMoviesFailure(errMessage: failure.errMessage));
      },
      (movies) {
        emit(GenreMoviesSuccess(genreMoviesList: movies));
      },
    );
  }
}
