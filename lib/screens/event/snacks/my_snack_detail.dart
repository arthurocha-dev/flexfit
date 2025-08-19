import 'package:flexfit7/models/snack.dart';
import 'package:flexfit7/providers/list_my_snacks_provider.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MySnackDetail extends StatelessWidget {
  const MySnackDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final snack = ModalRoute.of(context)!.settings.arguments as Snack;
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
            Icon(Icons.apple, size: SizeScreen.heightScreen * 0.07),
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
              child: Image.asset(snack.image, fit: BoxFit.cover),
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
                      snack.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: SizeScreen.widthScreen * 0.85,
              child: Text(
                snack.description,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.tertiary,
                  fontFamily: 'Inter',
                  fontSize: SizeScreen.heightScreen * 0.03,
                ),
                textAlign: TextAlign.left,
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 60, left: 20, bottom: 30),
              child: Row(
                children: [
                  Text(
                    'Ingredientes',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),

            Container(
              width: SizeScreen.widthScreen * 0.9,
              child: Text(
                snack.ingredients,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.tertiary,
                  fontFamily: 'Inter',
                  fontSize: SizeScreen.heightScreen * 0.03,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 60, left: 20, bottom: 30),
              child: Row(
                children: [
                  Text(
                    'Modo de Preparo',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),

            Container(
              width: SizeScreen.widthScreen * 0.9,
              child: Text(
                snack.modePreparate,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.tertiary,
                  fontFamily: 'Inter',
                  fontSize: SizeScreen.heightScreen * 0.03,
                ),
              ),
            ),

            SizedBox(height: SizeScreen.heightScreen * 0.1),

            SizedBox(
              height: SizeScreen.heightScreen * 0.08,
              child: ElevatedButton(
                onPressed: () {
                  Provider.of<ListMySnacksProvider>(
                    context,
                    listen: false,
                  ).removeSnack(snack.id, context);
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.tertiary,
                  textStyle: TextStyle(
                    fontSize: SizeScreen.heightScreen * 0.025,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: Text('Remover de Meus Favoritos'),
              ),
            ),

            SizedBox(height: SizeScreen.heightScreen * 0.15),
          ],
        ),
      ),
    );
  }
}
