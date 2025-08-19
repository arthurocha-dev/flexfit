import 'package:flexfit7/models/snack.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

class ListMySnacksProvider with ChangeNotifier {
  final List<Snack> listSnackProvider = [];

  void addList({
    required BuildContext context,
    required int idAdd,
    required String titleF,
    required String descriptionF,
    required String ingredientsF,
    required String modePreparateF,
    required Category categoryF,
    required String imageF,
  }) {
    if (listSnackProvider.any((a) => a.id == idAdd)) {
      return;
    }
    listSnackProvider.add(
      Snack(
        id: idAdd,
        title: titleF,
        description: descriptionF,
        ingredients: ingredientsF,
        modePreparate: modePreparateF,
        category: categoryF,
        image: imageF,
      ),
    );
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Hobby adicionado a Meus Favoritos',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.tertiary,
                  fontSize: SizeScreen.heightScreen * 0.018,
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 1),
        ),
      );
    });
  }

  void removeSnack(int id, BuildContext context) {
    listSnackProvider.removeWhere((x) => x.id == id);
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Hobby removido a Meus Favoritos',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.tertiary,
                  fontSize: SizeScreen.heightScreen * 0.018,
                ),
              ),
            ],
          ),
          duration: Duration(seconds: 1),
        ),
      );
    });
  }

  bool isFavorite(int id) {
    return listSnackProvider.any((y) => y.id == id);
  }
}
