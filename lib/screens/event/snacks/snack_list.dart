import 'package:flexfit7/models/snack.dart';
import 'package:flexfit7/utils/routes.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../data/list_snanck.dart';
import '../../../components/event_details/diet/item_container.dart';

class SnackList extends StatelessWidget {
  const SnackList({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Snack> allSnacks = listSnack;

    SizeScreen.init(context);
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
            Icon(
              FontAwesomeIcons.appleWhole,
              color: Theme.of(context).colorScheme.tertiary,
              size: SizeScreen.heightScreen * 0.05,
            ),
            SizedBox(width: SizeScreen.widthScreen * 0.13),
          ],
        ),
      ),
      body: GridView(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 50,
        ),
        children: allSnacks
            .map(
              (x) => ItemSnack(
                imagePath: x.image,
                title: x.title,
                onSelect: () {
                  Navigator.of(
                    context,
                  ).pushNamed(Routes.SNACK_DETAIL, arguments: x);
                },
              ),
            )
            .toList(),
      ),
    );
  }
}
