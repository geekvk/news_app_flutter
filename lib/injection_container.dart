import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:news_app/core/network/api_client.dart';
import 'package:news_app/features/news_list/domain/usecase/get_all_news_usecase.dart';
import 'package:news_app/features/news_list/presentation/bloc/news_bloc.dart';

import 'features/news_list/data/datasources/news_remote_datasource.dart';
import 'features/news_list/data/datasources/news_remote_datasource_impl.dart';
import 'features/news_list/data/repository/news_repository_impl.dart';
import 'features/news_list/domain/repository/news_repository.dart';

final sl = GetIt.instance;

Future<void>init()async{
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => ApiClient(dio : sl()));
  sl.registerLazySingleton(() => GetAllNewsUseCase(sl()));
  sl.registerLazySingleton<NewsRemoteDatasource>(
      () => NewsRemoteDatasourceImpl(apiClient: sl())
  );

  sl.registerLazySingleton<NewsRepository>(
      () => NewsRepositoryImpl(remoteDatasource : sl())
  );
  sl.registerFactory(() => NewsBloc(getAllNewsUseCase : sl()));

}