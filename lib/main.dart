import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list/data/todo_FireBase_Provider.dart';
import 'package:todo_list/repository/todo_repositoy.dart';
import 'package:todo_list/ui/todo_list_screen.dart';

import 'bloc/todo_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = TodoFireBaseProvider();
    final TodoRepository repository = TodoRepository(provider);
    return BlocProvider(
      create: (context) => TodoBloc(repository)..add(LoadTask()),
      child: MaterialApp(
        home: const TodoListScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
