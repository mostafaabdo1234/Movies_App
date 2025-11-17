import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/feature/home/data/models/genre_model.dart';
import 'package:movies_app/feature/home/data/repo/home_repo.dart';

part 'genre_list_state.dart';

class GenreListCubit extends Cubit<GenreListState> {
  GenreListCubit(this.homeRepo) : super(GenreListInitial());
  final HomeRepo homeRepo;
  Future<void> fetchGenreList() async {
    emit(GenreListLoading());
    var result = await homeRepo.fetchGenreList();
    result.fold(
      (failure) {
        emit(GenreListFailure(errMessage: failure.errMessage));
      },
      (genres) {
        emit(GenreListSuccess(genreList: genres));
      },
    );
  }
}
