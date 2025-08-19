import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

class ObjectivesButtons extends StatelessWidget {
  final String title;
  const ObjectivesButtons({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    SizeScreen.init(context);
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'Inter',
            fontSize: SizeScreen.heightScreen * 0.03,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () {},
          label: Icon(Icons.add),
          style: ElevatedButton.styleFrom(
            shape: CircleBorder(),
            iconColor: Colors.black,
            elevation: 5,
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
        SizedBox(width: SizeScreen.widthScreen * 0.1),
        ElevatedButton.icon(
          onPressed: () {},
          label: Icon(Icons.remove),
          style: ElevatedButton.styleFrom(
            shape: CircleBorder(),
            iconColor: Colors.black,
            elevation: 5,
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
