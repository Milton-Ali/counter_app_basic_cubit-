import 'package:counterapp_cubit/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/counter_cubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [BlocProvider(create: (_) => CounterCubit())],
        child: Homepage(),
      ),
    );
  }
}

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final countercubit = context.read<CounterCubit>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Counter App cubit',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              BlocBuilder<CounterCubit, int>(
                builder: (context, count) {
                  return Text('Counting Value: ${count}');
                },
              ),

              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  countercubit.increment();
                },
                child: Text('Increment'),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  countercubit.decrement();
                },
                child: Text('Decrement'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
