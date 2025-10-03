import 'package:bloc/bloc.dart';

// State class to manage multiple objects
class CounterState {
  final int counter;
  final String message;
  final bool isActive;

  CounterState({required this.counter, required this.message, required this.isActive});

  CounterState copyWith({int? counter, String? message, bool? isActive}) {
    return CounterState(counter: counter ?? this.counter, message: message ?? this.message, isActive: isActive ?? this.isActive);
  }
}

// This Cubit manages the CounterState
class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(counter: 0, message: 'Initial State', isActive: true));

  // Increment the counter
  void increment() => emit(state.copyWith(counter: state.counter + 1));

  // Decrement the counter
  void decrement() => emit(state.copyWith(counter: state.counter - 1));

  // Update the message
  void updateMessage(String newMessage) => emit(state.copyWith(message: newMessage));

  // Toggle the isActive flag
  void toggleActive() => emit(state.copyWith(isActive: !state.isActive));
}
