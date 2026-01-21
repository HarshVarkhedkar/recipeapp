import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:recipeapp/model/meal.dart';
import 'package:recipeapp/services/api_services.dart';

abstract class MealEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadCategories extends MealEvent {}

class LoadByCategory extends MealEvent {
  final String cat;
  LoadByCategory(this.cat);
}

class LoadDetail extends MealEvent {
  final String id;
  LoadDetail(this.id);
}

class LoadRandom extends MealEvent {}

abstract class MealState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MealInitial extends MealState {}

class MealLoading extends MealState {}

class CategoriesLoaded extends MealState {
  final List<MealCategory> items;
  CategoriesLoaded(this.items);
}

class MealsLoaded extends MealState {
  final List<Meal> items;
  MealsLoaded(this.items);
}

class DetailLoaded extends MealState {
  final Meal meal;
  DetailLoaded(this.meal);
}

class MealError extends MealState {
  final String error;
  MealError(this.error);
}

class MealBloc extends Bloc<MealEvent, MealState> {
  final apiservices api;
  MealBloc(this.api) : super(MealInitial()) {
    on<LoadCategories>((event, emit) async {
      emit(MealLoading());
      try {
        emit(CategoriesLoaded(await api.fetchcategory()));
      } catch (e) {
        emit(MealError(e.toString()));
      }
    });
    on<LoadByCategory>((event, emit) async {
      emit(MealLoading());
      try {
        emit(CategoriesLoaded(await api.fetchbycategory(event.cat)));
      } catch (e) {
        emit(MealError(e.toString()));
      }
    });
    on<LoadDetail>((event, emit) async {
      emit(MealLoading());
      try {
        emit(CategoriesLoaded(await api.fetchdetail(event.id)));
      } catch (e) {
        emit(MealError(e.toString()));
      }
    });
    on<LoadRandom>((event, emit) async {
      emit(MealLoading());
      try {
        emit(CategoriesLoaded(await api.fetchrandom()));
      } catch (e) {
        emit(MealError(e.toString()));
      }
    });
  }
}
