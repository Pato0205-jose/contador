import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pato/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:pato/features/counter/presentation/widgets/counter_label.dart';
import 'package:pato/features/counter/presentation/widgets/counter_value.dart';
import 'package:pato/features/counter/presentation/widgets/counter_button_group.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cubit Counter'),
      ),
      body: BlocBuilder<CounterCubit, int>(
        builder: (context, count) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                CounterValue(count: count),
                CounterLabel(count: count),
              ],
            ),
          );
        },
      ),
      floatingActionButton: const CounterButtonGroup(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}