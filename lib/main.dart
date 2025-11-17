import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/constant.dart';
import 'package:movies_app/core/utils/app_router.dart';
import 'package:movies_app/core/utils/server_locater.dart';
import 'package:movies_app/feature/home/data/repo/home_repo_impl.dart';
import 'package:movies_app/feature/home/presentation/manager/genre_list_cubit/genre_list_cubit.dart';
import 'package:movies_app/feature/home/presentation/manager/genre_movies_cubit/genre_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/manager/popular_movies_cubit/popular_movies_cubit.dart';

void main() {
  serverLocator();
  runApp(MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              PopularMoviesCubit(getIt.get<HomeRepoImpl>())
                ..fetchPopularMovies(),
        ),
        BlocProvider(
          create: (context) =>
              GenreListCubit((getIt.get<HomeRepoImpl>()))..fetchGenreList(),
        ),
        BlocProvider(
          create: (context) => GenreMoviesCubit(((getIt.get<HomeRepoImpl>()))),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryColor,
        ),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
