import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:recipeapp/bloc/bloc_meal.dart';
import 'package:recipeapp/screens/meal_details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  void initstate() {
    super.initState();
    print("object");
    loaddata();
    // context.read<MealBloc>().add(LoadCategories());
  }

  void loaddata() {
    print("ladcategories event");
    context.read<MealBloc>().add(LoadCategories());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ChefSide"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (__) => const Mealdetails(mealId: null)));
            },
          )
        ],
      ),
      body: BlocBuilder<MealBloc, MealState>(
        builder: (context, state) {
          if (state is MealLoading)
            return const Center(
              child: CircularProgressIndicator(),
            );

          if (state is CategoriesLoaded) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16),
              itemCount: state.items.length,
              itemBuilder: (ctx, i) => Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {},
                  child: Column(
                    children: [
                      Expanded(
                          child: Image.network(
                        state.items[i].name,
                        fit: BoxFit.cover,
                      )),
                      Text(state.items[i].name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
