import 'package:amit_statemanagement_rev/drills/d03_floor_&_grayout/floor_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FloorScreen extends StatelessWidget {
  const FloorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FloorCubit, int>(
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: Text('Floor Drill'),
          centerTitle: true,
          foregroundColor: Colors.white,
          backgroundColor: Colors.lightBlue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text('$state', style: TextStyle(fontSize: 45, fontWeight: .w500)),
            ],
          ),
        ),
        floatingActionButton: Column(
          mainAxisSize: .min,
          children: [
            FloatingActionButton(
              onPressed: () => context.read<FloorCubit>().increment(),
              child: Icon(Icons.add),
            ),
            SizedBox(height: 10),
            FloatingActionButton(
              onPressed: state == 0
                  ? null
                  : () => context.read<FloorCubit>().decrement(),
              child: Icon(Icons.remove),
            ),
            SizedBox(height: 10),
            FloatingActionButton(
              onPressed: () => context.read<FloorCubit>().reset(),
              child: Icon(Icons.refresh),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
