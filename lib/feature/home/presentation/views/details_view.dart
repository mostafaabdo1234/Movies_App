import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/feature/home/presentation/manager/cast_movies_cubit/cast_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/manager/details_movies_cubit/details_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/details_view_body.dart';

class DetailsView extends StatefulWidget {
  const DetailsView({super.key, required this.genreMoviesModel});
  final GenreMoviesModel genreMoviesModel;
  @override
  State<DetailsView> createState() => _DetailsViewState();
}

class _DetailsViewState extends State<DetailsView> {
  @override
  void initState() {
    BlocProvider.of<DetailsMoviesCubit>(
      context,
    ).fetchDetailsMovies(id: widget.genreMoviesModel.id.toString());
    BlocProvider.of<CastMoviesCubit>(
      context,
    ).fetchCastMovies(id: widget.genreMoviesModel.id.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Scaffold(body: DetailsViewBody()));
  }
}
