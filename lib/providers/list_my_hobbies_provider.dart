import 'package:flexfit7/models/mental.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ListMyHobbiesProvider with ChangeNotifier {
  final List<Mental> listMentalProvider = [];

  void addListHobbies({
    required BuildContext context,
    required int idAdd,
    required String titleF,
    required String descriptionF,
    required String imageF,
  }) {
    if (listMentalProvider.any((x) => x.id == idAdd)) {
      WidgetsBinding.instance.addPersistentFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Hobby já foi adicionado a Meus Favoritos',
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
      return;
    }
    listMentalProvider.add(
      Mental(
        id: idAdd,
        title: titleF,
        description: descriptionF,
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

  void removeListHobbies(int id, BuildContext context) {
    listMentalProvider.removeWhere((element) => element.id == id);
    notifyListeners();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Hobby removido de Meus Favoritos',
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

  bool isFavorited(int id) {
    return listMentalProvider.any((item) => item.id == id);
  }
}
