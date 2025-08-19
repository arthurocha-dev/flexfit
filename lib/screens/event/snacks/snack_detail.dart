import 'package:flexfit7/models/snack.dart';
import 'package:flexfit7/providers/list_my_snacks_provider.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class SnackDetail extends StatefulWidget {
  const SnackDetail({super.key});

  @override
  State<SnackDetail> createState() => _SnackDetailState();
}

class _SnackDetailState extends State<SnackDetail> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final snack = ModalRoute.of(context)!.settings.arguments as Snack;
      final favorite = Provider.of<ListMySnacksProvider>(
        context,
        listen: false,
      ).isFavorite(snack.id);

      setState(() {
        isCLickedFavorite = favorite;
      });
    });
  }

  late bool isCLickedFavorite = false;
  @override
  Widget build(BuildContext context) {
    final Snack snack = ModalRoute.of(context)!.settings.arguments as Snack;

    SizeScreen.init(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.tertiary,
          size: SizeScreen.heightScreen * 0.04,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              FontAwesomeIcons.appleWhole,
              color: Theme.of(context).colorScheme.tertiary,
              size: SizeScreen.heightScreen * 0.05,
            ),
            SizedBox(width: SizeScreen.widthScreen * 0.1),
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
            SizedBox(height: SizeScreen.heightScreen * 0.05),

            Container(
              width: SizeScreen.widthScreen * 0.9,
              height: SizeScreen.heightScreen * 0.1,
              child: Text(
                '${snack.title}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),

            Container(
              width: SizeScreen.widthScreen * 0.9,
              child: Text(
                '${snack.description}',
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

            SizedBox(height: SizeScreen.heightScreen * 0.2),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        onPressed: () {
          setState(() {
            isCLickedFavorite = !isCLickedFavorite;

            if (isCLickedFavorite == true) {
              Provider.of<ListMySnacksProvider>(context, listen: false).addList(
                context: context,
                idAdd: snack.id,
                titleF: snack.title,
                descriptionF: snack.description,
                ingredientsF: snack.ingredients,
                modePreparateF: snack.modePreparate,
                categoryF: snack.category,
                imageF: snack.image,
              );
            }

            if (isCLickedFavorite == false) {
              Provider.of<ListMySnacksProvider>(
                context,
                listen: false,
              ).removeSnack(snack.id, context);
            }
          });
        },
        child: Icon(
          isCLickedFavorite ? Icons.favorite : Icons.favorite_border_outlined,
        ),
      ),
    );
  }
}
