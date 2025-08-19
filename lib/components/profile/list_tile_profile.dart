import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

class ListTileProfile extends StatelessWidget {
  const ListTileProfile({
    super.key,
    required this.title,
    required this.icon,
    required this.fn,
  });
  final String title;
  final IconData icon;
  final Function() fn;

  @override
  Widget build(BuildContext context) {
    SizeScreen.init(context);
    return ListTile(
      onTap: () => fn(),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontFamily: 'Inter',
          color: Theme.of(context).colorScheme.tertiary,
          fontSize: SizeScreen.heightScreen * 0.03,
        ),
      ),
      leading: Icon(
        icon,
        color: Theme.of(context).colorScheme.tertiary,
        size: SizeScreen.heightScreen * 0.04,
      ),
    );
  }
}
