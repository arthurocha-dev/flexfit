import 'package:flexfit7/components/event_details/exercise/button_tab_bar.dart';
import 'package:flexfit7/models/exercise.dart';
import 'package:flexfit7/screens/event/exercise/exercise_list.dart';
import 'package:flutter/material.dart';

class ExercisePage extends StatefulWidget {
  const ExercisePage({super.key});

  @override
  State<ExercisePage> createState() => _ExercisePageState();
}

class _ExercisePageState extends State<ExercisePage> {
  @override
  Widget build(BuildContext context) {
    final typesList = [
      Type.tenMinutes,
      Type.fifteen,
      Type.twentyMinutos,
      Type.thirtyMinutes,
    ];
    final heightScreen = MediaQuery.of(context).size.height;
    return DefaultTabController(
      initialIndex: 0,
      length: 12,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 45),
                child: Text(
                  'Exercícios',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          backgroundColor: Theme.of(context).colorScheme.secondary,
          iconTheme: IconThemeData(
            color: Colors.white,
            size: heightScreen * 0.04,
          ),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(heightScreen * 0.07),
            child: MyButtonTabBar(),
          ),
        ),
        body: TabBarView(
          children: typesList
              .map((x) => ExerciseList(typeExercise: x))
              .toList(), // é o mesmo que ExerciseList(typeExercise: Type.chaster), ExerciseList(typeExercise: Type.legs), ExerciseList(typeExercise: Type.back)
        ),
      ),
    );
  }
}
