import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipeapp/bloc/bloc_meal.dart';
import 'package:recipeapp/screens/login.dart';
import 'package:recipeapp/services/api_services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => apiservices(),
      child: BlocProvider(
          create: (context) => MealBloc(context.read<apiservices>()),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme:
                ThemeData(useMaterial3: true, colorSchemeSeed: Colors.orange),
            home: login(),
          )),
    );
  }
}
