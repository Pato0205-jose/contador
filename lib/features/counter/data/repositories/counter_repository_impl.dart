import 'package:dartz/dartz.dart';
import 'package:pato/core/errors/failures.dart';
import 'package:pato/features/counter/data/datasources/counter_local_data_source.dart';

// REVISA ESTA RUTA: Si falla, puede que falte la subcarpeta 'models/' (la más común) o esté mal el nombre.
// La ruta más estándar en Clean Architecture es 'data/models/counter_model.dart'.
import 'package:pato/features/counter/data/models/counter_model.dart'; 

import 'package:pato/features/counter/domain/entities/counter.dart';
import 'package:pato/features/counter/domain/repositories/counter_repository.dart';


class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource localDataSource;

  CounterRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Counter>> getCounter() async {
    try {
      final localCounter = await localDataSource.getCounter();
      return Right(localCounter);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Counter>> incrementCounter() async {
    try {
      // 1. Obtener el CounterModel actual
      final currentCounter = await localDataSource.getCounter();
      
      // 2. Crear un nuevo CounterModel
      final newCounter = CounterModel(value: currentCounter.value + 1);
      
      // 3. Guardar el nuevo CounterModel
      await localDataSource.cacheCounter(newCounter);
      
      // 4. Devolver el resultado
      return Right(newCounter);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}