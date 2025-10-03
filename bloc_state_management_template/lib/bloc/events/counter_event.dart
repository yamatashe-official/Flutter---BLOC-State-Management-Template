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
