import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:movies_app/core/utils/api_services.dart';
import 'package:movies_app/feature/home/data/repo/home_repo_impl.dart';
import 'package:movies_app/feature/search/data/repo/search_repo_impl.dart';

final getIt = GetIt.instance;
void serverLocator() {
  getIt.registerSingleton<ApiServices>(ApiServices(Dio()));
  getIt.registerSingleton<HomeRepoImpl>(HomeRepoImpl(getIt.get<ApiServices>()));
  getIt.registerSingleton<SearchRepoImpl>(
    SearchRepoImpl(getIt.get<ApiServices>()),
  );
}
