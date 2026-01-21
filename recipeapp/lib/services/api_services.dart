import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:recipeapp/core/constraints.dart';
import 'package:recipeapp/model/meal.dart';
import 'package:http/http.dart' as http;

class apiservices {
  Future<List<MealCategory>> fetchcategory() async {
    print("Fetch category started");
    final response = await http.get(Uri.parse('${meal.base}/categories.php'));
    print("Fetch category done");
    if (response.statusCode == 200) {
      List data = json.decode(response.body)['strCategory'] as List;
      return data.map((e) => MealCategory.fromJson(e)).toList();
    } else {
      throw Exception("Failed Fetch");
    }
  }

  Future<List<MealCategory>> fetchbycategory(String cat) async {
    print("Fetch meal by category started");
    final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$cat'));
    print("Fetch meal by category done");
    if (response.statusCode == 200) {
      List data = json.decode(response.body)['strMeal'] as List;
      return data.map((e) => MealCategory.fromJson(e)).toList();
    } else {
      throw Exception("Failed Fetch meals");
    }
  }

  Future<List<MealCategory>> fetchdetail(String id) async {
    print("Fetch detail meal started");
    final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'));
    print("Fetch detail meal done");
    if (response.statusCode == 200) {
      List data = json.decode(response.body)['strMeal'][0];
      return data.map((e) => MealCategory.fromJson(e)).toList();
    } else {
      throw Exception("Failed Fetch random meals");
    }
  }

  Future<List<MealCategory>> fetchrandom() async {
    print("Fetch random meal started");
    final response = await http.get(Uri.parse('${meal.base}/random.php'));
    print("Fetch random meal done");
    if (response.statusCode == 200) {
      List data = json.decode(response.body)['strMeal'][0];
      return data.map((e) => MealCategory.fromJson(e)).toList();
    } else {
      throw Exception("Failed Fetch random meals");
    }
  }
}
