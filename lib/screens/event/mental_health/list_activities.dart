import 'package:flexfit7/components/event_details/mental/item_mental.dart';
import 'package:flexfit7/models/mental.dart';
import 'package:flexfit7/utils/routes.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import '../../../data/list_mental.dart';

class ListActivities extends StatelessWidget {
  const ListActivities({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Mental> allMentalList = mentalList;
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
            Icon(Icons.psychology, size: SizeScreen.heightScreen * 0.07),
            SizedBox(width: SizeScreen.widthScreen * 0.11),
          ],
        ),
      ),
      body: GridView(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 50,
        ),
        children: allMentalList
            .map(
              (index) => ItemMental(
                title: index.title,
                image: index.image,
                fn: () => Navigator.of(
                  context,
                ).pushNamed(Routes.MENTAL_DETEAIL, arguments: index),
              ),
            )
            .toList(),
      ),
    );
  }
}
