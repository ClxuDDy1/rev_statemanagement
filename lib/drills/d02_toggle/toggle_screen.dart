import 'package:amit_statemanagement_rev/drills/d02_toggle/toggle_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ToggleScreen extends StatelessWidget {
  const ToggleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ToggleCubit, bool>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: state ? Colors.white : Colors.grey,
          appBar: AppBar(
            title: Text('Toggle Trial'),
            centerTitle: true,
            foregroundColor: Colors.white,
            backgroundColor: Colors.lightBlue,
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: .center,
              mainAxisSize: .min,
              children: [
                Switch(
                  activeThumbColor: Colors.lightBlue,
                  value: state,
                  onChanged: (state) => context.read<ToggleCubit>().toggle(),
                ),
                Text(
                  state == true ? 'ON' : 'OFF',
                  style: TextStyle(
                    color: state ? Colors.lightBlue : Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
