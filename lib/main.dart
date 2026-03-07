import 'package:bloc_project/bloc/counter/counter_bloc.dart';
import 'package:bloc_project/bloc/switch/switch_bloc.dart';
import 'package:bloc_project/ui/counter/counter_screen.dart';
import 'package:bloc_project/ui/switch_example/switch_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CounterBloc()),
        BlocProvider(create: (context) => SwitchBloc()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const SwitchScreen(),
      ),
    );
  }
}
