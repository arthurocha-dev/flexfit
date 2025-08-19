import 'package:flexfit7/utils/routes.dart';
import 'package:flutter/material.dart';
import '../../../data/list_exercise.dart';
import '../../../models/exercise.dart';

class ExerciseList extends StatelessWidget {
  final Type typeExercise;
  const ExerciseList({super.key, required this.typeExercise});

  @override
  Widget build(BuildContext context) {


    final List<Exercise> listThenMinutes = allExercises
        .where((element) => element.exerciseType == typeExercise)
        .toList();

    return ListView.builder(
      itemCount: listThenMinutes.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => Navigator.pushNamed(
            context,
            Routes.EXERCISE_DETAIL,
            arguments: listThenMinutes[index],
          ),
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            margin: EdgeInsets.all(10),

            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: Image.asset(listThenMinutes[index].image),
            ),
          ),
        );
      },
    );
  }
}
