
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pato/features/counter/presentation/cubit/counter_cubit.dart';

class CounterButtonGroup extends StatelessWidget {
  const CounterButtonGroup({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Botón de decrementar
        FloatingActionButton(
          heroTag: 'decrement',
          onPressed: () => context.read<CounterCubit>().decrement(),
          child: const Icon(Icons.remove),
        ),
        const SizedBox(width: 16),
        // Botón de reiniciar
        FloatingActionButton(
          heroTag: 'reset',
          onPressed: () => context.read<CounterCubit>().reset(),
          child: const Icon(Icons.refresh),
        ),
        const SizedBox(width: 16),
        // Botón de incrementar
        FloatingActionButton(
          heroTag: 'increment',
          onPressed: () => context.read<CounterCubit>().increment(),
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
