import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int> {
  CounterCubit() : super(0);
  void increment() => emit(state + 1);
  void decrement() {
    if (state > 0) emit(state - 1);
  }

  // void reset() => emit(state - state);
  // void reset() => emit(state * 0);
  /*
   * You use the state if you need to use a previous or a next value:
   * like state + 1 or state - 1 or state / 2
   * but if you want the value to be 0 then just give the emit the value 0 
   * like so 
   */
  void reset() => emit(0);
}
