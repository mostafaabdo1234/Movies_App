import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/utils/server_locater.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';
import 'package:movies_app/feature/home/data/repo/home_repo_impl.dart';
import 'package:movies_app/feature/home/presentation/manager/cast_movies_cubit/cast_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/manager/details_movies_cubit/details_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/views/details_view.dart';
import 'package:movies_app/feature/home/presentation/views/home_view.dart';
import 'package:movies_app/feature/search/data/repo/search_repo_impl.dart';
import 'package:movies_app/feature/search/presentation/manager/search_result_cubit/search_result_cubit.dart';
import 'package:movies_app/feature/search/presentation/views/search_view.dart';
import 'package:movies_app/feature/splash/presentation/views/splash_view.dart';

abstract class AppRouter {
  static const homeView = '/homeView';
  static const detailsView = '/detailsView';
  static const searchView = '/searchView';
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),
      GoRoute(path: homeView, builder: (context, state) => HomeView()),
      GoRoute(
        path: detailsView,
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) =>
                  DetailsMoviesCubit(getIt.get<HomeRepoImpl>()),
            ),
            BlocProvider(
              create: (context) => CastMoviesCubit(getIt.get<HomeRepoImpl>()),
            ),
          ],
          child: DetailsView(genreMoviesModel: state.extra as GenreMoviesModel),
        ),
      ),
      GoRoute(
        path: searchView,
        builder: (context, state) => BlocProvider(
          create: (context) => SearchResultCubit(getIt.get<SearchRepoImpl>()),
          child: SearchView(),
        ),
      ),
    ],
  );
}
