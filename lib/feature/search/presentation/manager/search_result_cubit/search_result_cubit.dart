import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/feature/search/data/repo/search_repo.dart';

part 'search_result_state.dart';

class SearchResultCubit extends Cubit<SearchResultState> {
  SearchResultCubit(this.searchRepo) : super(SearchResultInitial());
  final SearchRepo searchRepo;
  Future<void> fetchSearchMovies({required String name}) async {
    emit(SearchResultLoading());
    var result = await searchRepo.searchResult(name: name);
    result.fold(
      (failure) {
        emit(SearchResultFailure(errMessage: failure.errMessage));
      },
      (movies) {
        emit(SearchResultSuccess(genreMovies: movies));
      },
    );
  }
}
