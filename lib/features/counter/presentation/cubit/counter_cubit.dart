
import 'package:bloc/bloc.dart';

class CounterCubit extends Cubit<int> {
  // 1. Estado inicial del contador
  CounterCubit() : super(0);

  // 2. Método para incrementar el contador
  void increment() => emit(state + 1);

  // Método para decrementar el contador
  void decrement() {
    if (state > 0) {
      emit(state - 1);
    }
  }

  // 3. Método para restablecer el contador a 0
  void reset() => emit(0);
}
