import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/feature/home/data/models/details_model.dart';
import 'package:movies_app/feature/home/data/repo/home_repo.dart';

part 'details_movies_state.dart';

class DetailsMoviesCubit extends Cubit<DetailsMoviesState> {
  DetailsMoviesCubit(this.homeRepo) : super(DetailsMoviesInitial());
  final HomeRepo homeRepo;
  Future<void> fetchDetailsMovies({required String id}) async {
    emit(DetailsMoviesLoading());
    var result = await homeRepo.fetchDetailsMovies(id: id);
    result.fold(
      (failure) {
        emit(DetailsMoviesFailure(errMessage: failure.errMessage));
      },
      (details) {
        emit(DetailsMoviesSuccess(detailsModel: details));
      },
    );
  }
}
