import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/home.dart';
import 'package:todo/logic/addTodo_cubit.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddtodoCubit(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Home()),
    );
  }
}
