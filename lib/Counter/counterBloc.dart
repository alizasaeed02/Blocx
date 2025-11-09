import 'package:blocEx/Counter/counterEvent.dart';
import 'package:blocEx/Counter/counterState.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent,CounterState>{
  CounterBloc():super(CounterInitialState(count: 0)) {
    //ON INCRENMENT EVENTT
    on<CounterIncrementEvent>((event, emit) {
      emit(CounterIncrementState(incCount: event.incCount+1));

    });

    on<CounterDecrementEvent>((event, emit) {
      emit(CounterDecrementState(decCount: event.decCount-1));

    });
  }
}
