import 'package:flexfit7/models/exercise.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/sqlite_controller.dart';

class ListMyWorkouts with ChangeNotifier {
  final List<Exercise> listExercise = [];
  final SqliteController sql = SqliteController();

  Future<void> addList({
    required BuildContext context,
    required int idAdd,
    required String titleAdd,
    required Type exerciseTypeAdd,
    required String descriptionAdd,
    required String imageAdd,
    required String videoAdd,
  }) async {
    if (listExercise.any((idAny) => idAny.id == idAdd)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Exercício já foi adicionado em Meus Treinos',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.tertiary,
                    fontSize: SizeScreen.heightScreen * 0.018,
                  ),
                ),
              ],
            ),
          ),
        );
      });
      return; //apesar de a função ser void, pode-se usar o return sozinho apenas pra interromper a função, assim ele segue a logica de função void
    }
    final newExercise = Exercise(
      id: idAdd,
      title: titleAdd,
      exerciseType: exerciseTypeAdd,
      description: descriptionAdd,
      image: imageAdd,
      video: videoAdd,
    );

    try {
      await sql.insertExercise(newExercise);
      listExercise.add(newExercise);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Exercício adicionado a Meus Treinos',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.tertiary,
                  fontSize: SizeScreen.heightScreen * 0.018,
                ),
              ),
              TextButton(
                onPressed: () {
                  Provider.of<ListMyWorkouts>(
                    context,
                    listen: false,
                  ).removeExercise(idAdd);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Ação desfeita',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.tertiary,
                              fontSize: SizeScreen.heightScreen * 0.018,
                            ),
                          ),
                        ],
                      ),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: Text(
                  'DESFAZER',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                    fontSize: SizeScreen.heightScreen * 0.018,
                  ),
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      removeExercise(newExercise.id);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Erro ao adicionar a Meus Treinos',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.tertiary,
                    fontSize: SizeScreen.heightScreen * 0.018,
                  ),
                ),
              ],
            ),
          ),
        );
      });
    }
  }

  void removeExercise(int id) async {
    await sql.deleteExerciseSql(id);
    listExercise.removeWhere((x) => x.id == id);
    notifyListeners();
  }

  Future<void> loadExerciseFromDb() async {
    final exercisesDb = await sql.getAllExercise();
    listExercise.clear();
    listExercise.addAll(exercisesDb);
    notifyListeners();
  }
}
