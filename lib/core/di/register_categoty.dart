
// void registerCategory() {
//   sl.registerLazySingleton<RemoteDataSource>(
//     () => RemoteDataSourceImpl(
//       apiService: sl<ApiService>(),
//     ),
//   );
//   //// register category
//   sl.registerLazySingleton<CategoryLocalDataSource>(
//     () => LocalDataSourceImpl(box: Hive.box('cacheCategory')),
//   );

//   sl.registerLazySingleton<CategoryRepository>(
//     () => CategoryRepoImpl(
//         localDataSource: sl<CategoryLocalDataSource>(),
//         remoteDataSource: sl<RemoteDataSource>(),
//         networkInfo: sl<NetworkInfo>()),
//   );

//   sl.registerLazySingleton<GetCategoryData>(() => GetCategoryData(
//         categoryRepository: sl<CategoryRepository>(),
//       ));

//   sl.registerFactory<CategoryBloc>(
//     () => CategoryBloc(getCategorydata: sl<GetCategoryData>()),
//   );
// }