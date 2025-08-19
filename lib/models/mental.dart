class Mental {
  static int idCounter = 0;

  final int id;
  final String title;
  final String description;
  final String image;

  Mental({
    int? id,
    required this.title,
    required this.description,
    required this.image,
  }) : id = id ?? idCounter++;
}
