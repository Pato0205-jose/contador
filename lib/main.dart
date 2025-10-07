import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// ¡RUTA CORREGIDA PROBANDO: presentation/cubit/! 
// Si esta línea sigue en rojo, debes cambiar 'cubit' por la carpeta real donde está tu CounterCubit.
import 'package:pato/features/counter/presentation/cubit/counter_cubit.dart'; 

import 'package:pato/features/counter/presentation/pages/counter_page.dart';
import 'injection_container.dart' as di;

import 'package:pato/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Inyectamos el CounterCubit
      create: (_) => di.sl<CounterCubit>(), 
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Counter App',
        theme: AppTheme.lightTheme,
        home: const CounterPage(),
      ),
    );
  }
}