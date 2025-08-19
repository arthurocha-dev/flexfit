import 'package:flexfit7/models/mental.dart';
import 'package:flexfit7/providers/list_my_hobbies_provider.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MentalDetail extends StatefulWidget {
  const MentalDetail({super.key});

  @override
  State<MentalDetail> createState() => _MentalDetailState();
}

class _MentalDetailState extends State<MentalDetail> {
  @override
  void initState() {
    super.initState();

    // Usando addPostFrameCallback pra garantir que o context esteja disponível
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final activitie = ModalRoute.of(context)!.settings.arguments as Mental; // temos que recriar o activate pq ele está fora do build
      final isFavorite = Provider.of<ListMyHobbiesProvider>(
        context,
        listen: false,
      ).isFavorited(activitie.id);

      setState(() {
        favoriteClicked = isFavorite;
      });
    });
  }

  bool favoriteClicked = false;

  @override
  Widget build(BuildContext context) {
    final activitie = ModalRoute.of(context)!.settings.arguments as Mental;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.tertiary,
          size: SizeScreen.heightScreen * 0.04,
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.psychology, size: SizeScreen.heightScreen * 0.07),
            SizedBox(width: SizeScreen.widthScreen * 0.11),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: SizeScreen.widthScreen,
              height: SizeScreen.heightScreen * 0.3,
              child: Image.asset(activitie.image, fit: BoxFit.cover),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: SizeScreen.heightScreen * 0.03,
                left: SizeScreen.widthScreen * 0.05,
              ),
              child: Row(
                children: [
                  Container(
                    width: SizeScreen.widthScreen * 0.8,
                    height: SizeScreen.heightScreen * 0.08,
                    child: Text(
                      activitie.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: SizeScreen.widthScreen * 0.85,
              child: Text(
                '${activitie.description}',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.tertiary,
                  fontFamily: 'Inter',
                  fontSize: SizeScreen.heightScreen * 0.03,
                ),
                textAlign: TextAlign.left,
              ),
            ),

            SizedBox(height: SizeScreen.heightScreen * 0.2),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        onPressed: () {
          print('favorito está: {$favoriteClicked}');
          setState(() {
            favoriteClicked = !favoriteClicked;

            if (favoriteClicked == true) {
              Provider.of<ListMyHobbiesProvider>(
                context,
                listen: false,
              ).addListHobbies(
                context: context,
                idAdd: activitie.id,
                titleF: activitie.title,
                descriptionF: activitie.description,
                imageF: activitie.image,
              );
            }

            if (favoriteClicked == false) {
              Provider.of<ListMyHobbiesProvider>(
                context,
                listen: false,
              ).removeListHobbies(activitie.id, context);
            }
          });
        },
        child: Icon(
          favoriteClicked ? Icons.favorite : Icons.favorite_border_outlined,
        ),
      ),
    );
  }
}
