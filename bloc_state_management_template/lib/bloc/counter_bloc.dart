import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

// Events for the CounterBloc
abstract class CounterEvent extends Equatable {
  const CounterEvent();

  @override
  List<Object> get props => [];
}

class IncrementCounter extends CounterEvent {}

class DecrementCounter extends CounterEvent {}

class UpdateMessage extends CounterEvent {
  final String message;

  const UpdateMessage(this.message);

  @override
  List<Object> get props => [message];
}

class ToggleActive extends CounterEvent {}

// State for the CounterBloc
class CounterState extends Equatable {
  final int counter;
  final String message;
  final bool isActive;

  const CounterState({required this.counter, required this.message, required this.isActive});

  CounterState copyWith({int? counter, String? message, bool? isActive}) {
    return CounterState(counter: counter ?? this.counter, message: message ?? this.message, isActive: isActive ?? this.isActive);
  }

  @override
  List<Object> get props => [counter, message, isActive];
}

// Bloc for managing CounterState
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(counter: 0, message: 'Initial State', isActive: true)) {
    on<IncrementCounter>((event, emit) {
      emit(state.copyWith(counter: state.counter + 1));
    });

    on<DecrementCounter>((event, emit) {
      emit(state.copyWith(counter: state.counter - 1));
    });

    on<UpdateMessage>((event, emit) {
      emit(state.copyWith(message: event.message));
    });

    on<ToggleActive>((event, emit) {
      emit(state.copyWith(isActive: !state.isActive));
    });
  }
}
