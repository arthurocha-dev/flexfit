import 'package:flexfit7/models/exercise.dart';
import 'package:flexfit7/providers/list_my_workouts_provider.dart';
import 'package:flexfit7/utils/routes.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyWorkoutsScreen extends StatefulWidget {
  const MyWorkoutsScreen({super.key});

  @override
  State<MyWorkoutsScreen> createState() => _MyWorkoutsScreenState();
}

class _MyWorkoutsScreenState extends State<MyWorkoutsScreen> {
  @override
  void initState() {
    super.initState();
    _loadProviderData();
  }

  void _loadProviderData() async {
    await Provider.of<ListMyWorkouts>(
      context,
      listen: false,
    ).loadExerciseFromDb();
  }

  @override
  Widget build(BuildContext context) {
    final exerciseProvider = Provider.of<ListMyWorkouts>(context, listen: true);
    final List<Exercise> listExerciseProvider = exerciseProvider.listExercise;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.tertiary,
          size: SizeScreen.heightScreen * 0.04,
        ),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Meus Treinos', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(width: SizeScreen.widthScreen * 0.1),
          ],
        ),
      ),
      body: listExerciseProvider.isEmpty
          ? Center(
              child: Text(
                'Nenhum Exercício adicionado',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            )
          : ListView.builder(
              itemCount: listExerciseProvider.length,
              itemBuilder: (context, index) => InkWell(
                onTap: () => Navigator.of(context).pushNamed(
                  Routes.MY_WORKOUTS_DETAIL,
                  arguments: listExerciseProvider[index],
                ),
                child: Container(
                  width: SizeScreen.heightScreen * 0.9,
                  height: SizeScreen.heightScreen * 0.25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey,
                  ),
                  margin: EdgeInsets.all(12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      listExerciseProvider[index].image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
