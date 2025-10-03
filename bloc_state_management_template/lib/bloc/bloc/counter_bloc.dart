import 'package:flutter_bloc/flutter_bloc.dart';
import '../events/counter_event.dart';
import '../states/counter_state.dart';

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
