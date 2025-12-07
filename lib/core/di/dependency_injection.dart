
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/networking/dio_factory.dart';
import '../../features/auth/domain/usecases/auth_usecase.dart';
import '../response/bloc/app_bloc.dart';
import '../services/local_storage_service.dart';
import '../services/offline_cache_service.dart';

import '../../features/auth/data/datasources/auth_datasource.dart';
import '../../features/auth/data/repositories/AuthRepositoryImpl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';



final getIt = GetIt.instance;

Future<void> setupGetIt() async {
   Dio dio = DioHelper.dio;
  // ================= Core Services =================
  // Initialize SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Register LocalStorageService
  getIt.registerLazySingleton<LocalStorageService>(
    () => LocalStorageService(getIt<SharedPreferences>()),
  );
  getIt.registerLazySingleton<OfflineCacheService>(
    () => OfflineCacheService(getIt<SharedPreferences>()),
  );




  // ================= App Bloc =================
  getIt.registerLazySingleton<AppBloc>(
    () => AppBloc(localStorageService: getIt<LocalStorageService>()),
  );
  getIt.registerLazySingleton<AuthDataSource>(() => AuthDataSource(dio));
  // ================= AUTH =================
  getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(dataSource: getIt()));

  // usecases
  getIt.registerLazySingleton<AuthUseCase>(() => AuthUseCase( repository: getIt()));

  // bloc
  getIt.registerLazySingleton<AuthBloc>(() => AuthBloc(useCase: getIt()


      ));
  }
