import 'package:flexfit7/models/exercise.dart';
import 'package:sqflite/sqflite.dart';

class SqliteController {
  late final Database _db;

  Future<void> initDb() async {
    var dataBasePath = await getDatabasesPath();
    String path = '$dataBasePath/flexfit.db';

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''CREATE TABLE MyWorkouts(
        id INTEGER PRIMARY KEY,
        title TEXT,
        type TEXT,
        description TEXT,
        image TEXT,
        video TEXT)''');
      },
    );
  }

  Future<void> insertExercise(Exercise exercise) async {
    await _db.insert('MyWorkouts', {
      'id': exercise.id,
      'title': exercise.title,
      'description': exercise.description,
      'image': exercise.image,
      'video': exercise.video,
      'type': exercise.exerciseType.name,
    });
  }

  Future<void> deleteExerciseSql(int id) async {
    await _db.delete('MyWorkouts', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Exercise>> getAllExercise() async {
    final List<Map<String, dynamic>> lines = await _db.query('MyWorkouts');

    return lines
        .map(
          (indice) => Exercise(
            id: indice['id'],
            title: indice['title'],
            exerciseType: indice['exerciseType'],
            description: indice['description'],
            image: indice['image'],
            video: indice['video'],
          ),
        )
        .toList();
  }
}
