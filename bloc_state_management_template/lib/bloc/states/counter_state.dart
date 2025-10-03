import 'package:equatable/equatable.dart';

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
