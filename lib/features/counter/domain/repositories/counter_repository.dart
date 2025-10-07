
import 'package:dartz/dartz.dart';
import 'package:pato/core/errors/failures.dart';
import 'package:pato/features/counter/domain/entities/counter.dart';

abstract class CounterRepository {
  Future<Either<Failure, Counter>> getCounter();
  Future<Either<Failure, Counter>> incrementCounter();
}
