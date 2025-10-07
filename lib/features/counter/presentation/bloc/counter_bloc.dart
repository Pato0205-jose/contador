
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pato/core/usecases/usecase.dart';
import 'package:pato/features/counter/domain/usecases/get_counter.dart';
import 'package:pato/features/counter/domain/usecases/increment_counter.dart';
import 'package:pato/features/counter/presentation/bloc/counter_event.dart';
import 'package:pato/features/counter/presentation/bloc/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  final GetCounter getCounter;
  final IncrementCounter incrementCounter;

  CounterBloc({
    required this.getCounter,
    required this.incrementCounter,
  }) : super(CounterInitial()) {
    on<GetCounterValue>((event, emit) async {
      emit(CounterLoading());
      final failureOrCounter = await getCounter(NoParams());
      failureOrCounter.fold(
        (failure) => emit(const CounterError(message: 'Failed to get counter value')),
        (counter) => emit(CounterLoaded(counter: counter)),
      );
    });

    on<IncrementCounterEvent>((event, emit) async {
      emit(CounterLoading());
      final failureOrCounter = await incrementCounter(NoParams());
      failureOrCounter.fold(
        (failure) => emit(const CounterError(message: 'Failed to increment counter')),
        (counter) => emit(CounterLoaded(counter: counter)),
      );
    });
  }
}
