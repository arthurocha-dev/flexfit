enum Type {
  tenMinutes,
  fifteen,
  twentyMinutos,
  thirtyMinutes,
  sixtyMinutes,
  chest,
  back,
  arms,
  abdomen,
  legs,
  senior,
  mobility,
  pregnantWomen,
}


class Exercise {
  static int idCounter = 0;
  final int id;
  final String title;
  final Type exerciseType;
  final String description;
  final String image;
  final String video;

  Exercise({
    int? id,
    required this.title,
    required this.exerciseType,
    required this.description,
    required this.image,
    required this.video,
  }) : id = id ?? idCounter++;
}
