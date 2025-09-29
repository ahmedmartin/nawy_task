import 'package:clean_architecture_posts_app/explre/data/datasources/explore_remote_data_source.dart';
import 'package:clean_architecture_posts_app/explre/data/repositories/explore_repository_impl.dart';
import 'package:clean_architecture_posts_app/explre/domain/entities/compund.dart';
import 'package:clean_architecture_posts_app/explre/domain/repositories/explore_repository.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_all_areas_use_case.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_all_compounds_use_case.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_all_filters_use_case.dart';
import 'package:clean_architecture_posts_app/explre/domain/usecases/get_search_result_use_case.dart';
import 'package:clean_architecture_posts_app/explre/presentation/bloc/area/area_cubit.dart';
import 'package:clean_architecture_posts_app/explre/presentation/bloc/compound/compound_cubit.dart';
import 'package:clean_architecture_posts_app/explre/presentation/bloc/filter/filter_cubit.dart';
import 'package:clean_architecture_posts_app/explre/presentation/bloc/search_result/search_result_cubit.dart';
import 'package:clean_architecture_posts_app/favorite/data/data_source/favorite_locale_data_source.dart';
import 'package:clean_architecture_posts_app/favorite/data/repository/favorite_repo_impl.dart';
import 'package:clean_architecture_posts_app/favorite/domain/repository/favorite_repo.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/add_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/check_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/delete_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_all_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/domain/use_case/get_apartment_use_case.dart';
import 'package:clean_architecture_posts_app/favorite/presentation/cubit/apartment_local_storage_cubit.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

import 'core/network/network_info.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

final sl = GetIt.instance;

Future<void> init() async {
//! Features - posts

// Bloc

  sl.registerFactory(() => CompoundCubit(getAllCompoundsUseCase: sl()));
  sl.registerFactory(() => AreaCubit(allAreasUseCase: sl()));
  sl.registerFactory(() => SearchResultCubit(getSearchResultUseCase: sl()));
  sl.registerFactory(() => FilterCubit(getAllFiltersUseCase: sl()));
  sl.registerFactory(() => ApartmentLocalStorageCubit(
        addApartmentUseCase: sl(),
        checkApartmentUseCase: sl(),
        deleteApartmentUseCase: sl(),
        getAllApartmentUseCase: sl(),
        getApartmentUseCase: sl(),
      ));

// Usecases

  sl.registerLazySingleton(() => GetAllAreasUseCase(sl()));
  sl.registerLazySingleton(() => GetAllCompoundsUseCase(sl()));
  sl.registerLazySingleton(() => GetSearchResultUseCase(sl()));
  sl.registerLazySingleton(() => GetAllFiltersUseCase(sl()));

  sl.registerLazySingleton(() => AddApartmentUseCase(sl()));
  sl.registerLazySingleton(() => DeleteApartmentUseCase(sl()));
  sl.registerLazySingleton(() => CheckApartmentUseCase(sl()));
  sl.registerLazySingleton(() => GetAllApartmentUseCase(sl()));
  sl.registerLazySingleton(() => GetApartmentUseCase(sl()));

// Repository

  sl.registerLazySingleton<ExploreRepository>(
      () => ExploreRepositoryImpl(remoteDataSource: sl(), networkInfo: sl()));
  sl.registerLazySingleton<FavoriteRepo>(
      () => FavoriteRepoImpl(favoriteLocaleDataSource: sl()));

// Datasources

  sl.registerLazySingleton<ExploreRemoteDataSource>(
      () => ExploreRemoteDataSourceImpl(client: sl()));

  sl.registerLazySingleton<FavoriteLocaleDataSource>(
      () => FavoriteLocaleDataSourceImp(apartmentBox: sl()));

//! Core

  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

//! External

  //  Future<Box> initial() async {
  //   Hive.box('Apartment_Key');
  //   return await Hive.openBox('Apartment_Key');
  //  }
 
final apartmentBox = await Hive.openBox('Apartment_Key');
  sl.registerLazySingleton(()  => apartmentBox);
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => InternetConnectionChecker());
}



