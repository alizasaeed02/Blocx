import 'package:blocEx/Counter/counterBloc.dart';
import 'package:blocEx/Counter/counterEvent.dart';
import 'package:blocEx/Counter/counterState.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  static int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("counter app using bloc")),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocConsumer<CounterBloc, CounterState>(
                listener: (context, state) {
                  if (state is CounterIncrementState) {
                    var snack = SnackBar(
                        content: Text('increnment btn pressed'));
                    ScaffoldMessenger.of(context).showSnackBar(snack);
                  }
                  else if (state is CounterDecrementState) {
                    var snack = SnackBar(
                        content: Text('Decrenment btn pressed'));
                    ScaffoldMessenger.of(context).showSnackBar(snack);
                  }
                },
                builder: (context, state) {
                  if (state is CounterInitialState) {
                    return Text(
                        state.count.toString(), style: const TextStyle());
                  } else if (state is CounterIncrementState) {
                    return Text(
                        state.incCount.toString(), style: const TextStyle());
                  } else if (state is CounterDecrementState) {
                    return Text(
                        state.decCount.toString(), style: const TextStyle());
                  } else {
                    return Container();
                  }
                },
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      BlocProvider.of<CounterBloc>(context)
                          .add(CounterIncrementEvent(incCount: counter++));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: const Text(
                      "+",
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      BlocProvider.of<CounterBloc>(context)
                          .add(CounterDecrementEvent(decCount: counter--));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: const Text(
                      "-",
                      style: TextStyle(color: Colors.black, fontSize: 32),
                    ),
                  ),
                ],
              ),
            ],
          )
      ),
    );
  }
}
