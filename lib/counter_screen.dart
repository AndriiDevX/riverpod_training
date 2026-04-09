import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'counter_provider.dart';

class CounterScreen extends ConsumerWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);

    return  Scaffold(
        body: Center(
          child: Text(
            '$count',
            style: TextStyle(fontSize: 40),
          ),
        ),
        floatingActionButton: Column(
          children: [FloatingActionButton(
            onPressed: () => ref.read(counterProvider.notifier).increment(),
            child: Icon(Icons.add),
        ),
        SizedBox(height: 10,),
        FloatingActionButton(
          onPressed:  () => ref.read(counterProvider.notifier).decrement(),
          child: Icon(Icons.remove),
          )
        ],
        ),
      

    );
  }
}