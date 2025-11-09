import 'package:blocEx/Counter/counterBloc.dart';
import 'package:blocEx/Counter/counterPage/counterpage.dart';
import 'package:blocEx/screens/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:blocEx/screens/ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>LoginBloc(),
      child: MaterialApp(
        title: 'BLOC Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home:  uiscreen(),
      ),
    );
  }
}