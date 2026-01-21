import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipeapp/bloc/bloc_meal.dart';

class Mealdetails extends StatefulWidget {
  final String? mealId;

  const Mealdetails({super.key, this.mealId});

  @override
  State<Mealdetails> createState() => _MealdetailsState();
}

class _MealdetailsState extends State<Mealdetails> {
  @override
  void initState() {
    if (widget.mealId == null)
      context.read<MealBloc>().add(LoadRandom());
    else
      context.read<MealBloc>().add(LoadDetail(widget.mealId!));
  }

  Widget build(BuildContext context) {
    return Scaffold();
  }
}
