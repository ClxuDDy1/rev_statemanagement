import 'package:amit_statemanagement_rev/drills/d03_floor_&_grayout/floor_cubit.dart';
import 'package:amit_statemanagement_rev/drills/d03_floor_&_grayout/floor_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => FloorCubit(),
        child: FloorScreen(),
      ),
      // home: BlocProvider(
      //   create: (context) => ToggleCubit(),
      //   child: ToggleScreen(),
      // ),
      // home: BlocProvider(
      //   create: (context) => CounterCubit(),
      //   child: CounterScreen(),
      // ),
    );
  }
}
