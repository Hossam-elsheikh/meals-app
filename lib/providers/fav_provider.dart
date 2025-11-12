import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meals_app/models/meal.dart';

class FavMealsNotifier extends StateNotifier<List<Meal>> {
  FavMealsNotifier()
    : super(
        // initial data
        [],
      );

  // methods
  bool toggleMealsFavStatus(Meal meal) {
    final isExisting = state.contains(meal);
    // you cannot edit the list above you have to create a new one, design pattern enforced
    if (isExisting) {
      // where gives us a new list
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favMeals = StateNotifierProvider<FavMealsNotifier, List<Meal>>((ref) {
  return FavMealsNotifier();
});
