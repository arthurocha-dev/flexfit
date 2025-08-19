import 'package:flutter/material.dart';

class ObjectivesProviderData with ChangeNotifier {
  // Campos públicos (do jeito que você está usando)
  String exerciseTime = '';
  String exerciseTimeObjective = '';
  String snackQuantity = '';
  String snackQuantityObjective = '';
  String hobbyTime = '';
  String hobbyTimeObjective = '';

  void update({
    required String newExerciseTime,
    required String newExerciseTimeObjective,
    required String newSnackQuantity,
    required String newSnackQuantityObjective,
    required String newHobbyTime,
    required String newHobbyTimeObjective,
  }) {
    exerciseTime = newExerciseTime;
    exerciseTimeObjective = newExerciseTimeObjective;
    snackQuantity = newSnackQuantity;
    snackQuantityObjective = newSnackQuantityObjective;
    hobbyTime = newHobbyTime;
    hobbyTimeObjective = newHobbyTimeObjective;
    notifyListeners();
  }
}
