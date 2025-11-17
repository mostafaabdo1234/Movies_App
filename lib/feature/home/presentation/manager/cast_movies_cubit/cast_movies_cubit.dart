import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/feature/home/data/models/cast_model.dart';
import 'package:movies_app/feature/home/data/repo/home_repo.dart';

part 'cast_movies_state.dart';

class CastMoviesCubit extends Cubit<CastMoviesState> {
  CastMoviesCubit(this.homeRepo) : super(CastMoviesInitial());
  final HomeRepo homeRepo;
  Future<void> fetchCastMovies({required String id}) async {
    emit(CastMoviesLoading());
    var result = await homeRepo.fetchCastMovies(id: id);
    result.fold(
      (failure) {
        emit(CastMoviesFailure(errMessage: failure.errMessage));
      },
      (casts) {
        emit(CastMoviesSuccess(castList: casts));
      },
    );
  }
}
