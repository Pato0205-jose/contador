import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pato/features/counter/data/datasources/counter_local_data_source.dart';
import 'package:pato/features/counter/data/repositories/counter_repository_impl.dart';
import 'package:pato/features/counter/domain/repositories/counter_repository.dart';
import 'package:pato/features/counter/domain/usecases/get_counter.dart';
import 'package:pato/features/counter/domain/usecases/increment_counter.dart';
import 'package:pato/features/counter/presentation/cubit/counter_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Counter
  // Cubit
  sl.registerFactory(
    () => CounterCubit(),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCounter(sl()));
  sl.registerLazySingleton(() => IncrementCounter(sl()));

  // Repository
  sl.registerLazySingleton<CounterRepository>(
    () => CounterRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<CounterLocalDataSource>(
    () => CounterLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}