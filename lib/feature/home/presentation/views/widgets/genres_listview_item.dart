import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/constant.dart';
import 'package:movies_app/core/widgets/custom_error_message.dart';
import 'package:movies_app/feature/home/presentation/manager/genre_list_cubit/genre_list_cubit.dart';
import 'package:movies_app/feature/home/presentation/manager/genre_movies_cubit/genre_movies_cubit.dart';

class GenresListviewItem extends StatefulWidget {
  const GenresListviewItem({super.key});
  @override
  State<GenresListviewItem> createState() => _GenresListviewItemState();
}

class _GenresListviewItemState extends State<GenresListviewItem> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GenreListCubit, GenreListState>(
      listener: (context, state) {
        if (state is GenreListSuccess) {
          if (selectedIndex == 0) {
            final genreId = state.genreList.first.id.toString();
            BlocProvider.of<GenreMoviesCubit>(
              context,
            ).fetchGenreMovies(id: genreId);
          }
        }
      },
      builder: (context, state) {
        if (state is GenreListSuccess) {
          return SizedBox(
            height: 43,
            child: ListView.builder(
              itemCount: state.genreList.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final bool isSelected = index == selectedIndex;
                final genre = state.genreList[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      BlocProvider.of<GenreMoviesCubit>(
                        context,
                      ).fetchGenreMovies(id: genre.id.toString());
                    },
                    child: Container(
                      width: 130,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.grey[850] : kPrimaryColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          genre.name,
                          style: TextStyle(
                            fontSize: 18,
                            color: isSelected ? Colors.white : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        } else if (state is GenreListFailure) {
          return CustomErrorMessage(errMessage: state.errMessage);
        } else {
          return Center(child: CircularProgressIndicator(color: kPrimaryColor));
        }
      },
    );
  }
}
