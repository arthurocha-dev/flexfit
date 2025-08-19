import 'package:flutter/material.dart';

class OptionsActionsTwo extends StatelessWidget {
  final Function() fn;
  final String text;
  final IconData icon;
  const OptionsActionsTwo({
    super.key,
    required this.fn,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final heightScreen = MediaQuery.of(context).size.height;
    final widthScreen = MediaQuery.of(context).size.width;
    return InkWell(
      splashColor: Theme.of(context).colorScheme.tertiary,
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        fn();
      },
      child: Container(
        width: widthScreen * 0.43,
        height: heightScreen * 0.13,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 30, top: 15),
                  child: Icon(
                    icon,
                    color: Theme.of(context).colorScheme.tertiary,
                    size: 40,
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 15, left: 15),
                  child: Text(
                    text,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.tertiary,
                      fontFamily: 'Inter',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
