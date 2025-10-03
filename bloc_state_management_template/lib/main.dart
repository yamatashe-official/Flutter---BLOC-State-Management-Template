import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/bloc/counter_bloc.dart';
import 'bloc/events/counter_event.dart';
import 'bloc/states/counter_state.dart' as BlocState;
import 'cubit/counter_cubit.dart';
import 'cubit/counter_cubit.dart' as CubitState;

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => CounterBloc()),
          BlocProvider(create: (context) => CounterCubit()),
        ],
        child: const HomeScreen(),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BLoC vs Cubit Example')),
      body: SizedBox(
        width: double.infinity,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                context.read<CounterCubit>().increment();
              },
              child: const Text('Cubit Increment'),
            ),
            const SizedBox(height: 8),
            BlocBuilder<CounterCubit, CubitState.CounterState>(
              builder: (context, state) {
                return Text('Cubit Counter: ${state.counter}');
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                context.read<CounterCubit>().toggleActive();
              },
              child: const Text('Cubit Toggle Active'),
            ),
            const SizedBox(height: 8),
            BlocBuilder<CounterCubit, CubitState.CounterState>(
              builder: (context, state) {
                return Text('Cubit Active: ${state.isActive}');
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                context.read<CounterBloc>().add(IncrementCounter());
              },
              child: const Text('Bloc Increment'),
            ),
            const SizedBox(height: 8),
            BlocBuilder<CounterBloc, BlocState.CounterState>(
              builder: (context, state) {
                return Text('Bloc Counter: ${state.counter}');
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                context.read<CounterBloc>().add(ToggleActive());
              },
              child: const Text('Bloc Toggle Active'),
            ),
            const SizedBox(height: 8),
            BlocBuilder<CounterBloc, BlocState.CounterState>(
              builder: (context, state) {
                return Text('Bloc Active: ${state.isActive}');
              },
            ),
          ],
        ),
      ),
    );
  }
}
