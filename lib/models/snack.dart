enum Category { lunch, breakfast, dinner, snack, dessert, vitamins }

class Snack {
  static int idConter = 0;
  final int id;
  final String title;
  final String description;
  final String ingredients;
  final String modePreparate;
  final Category category;
  final String image;

  Snack({
    int? id,
    required this.title,
    required this.description,
    required this.ingredients,
    required this.modePreparate,
    required this.category,
    required this.image,
  }):id = id ?? idConter++ ;

  String get categorySnack {
    switch (category) {
      case Category.lunch:
        return 'Café da Manhã';

      case Category.breakfast:
        return 'Almoço';

      case Category.dinner:
        return 'Jantar';

      case Category.snack:
        return 'Lanches';

      case Category.dessert:
        return 'Sobremesas';

      case Category.vitamins:
        return 'Bebidas';
    }
  }
}
