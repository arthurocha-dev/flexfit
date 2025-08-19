import 'package:flexfit7/utils/routes.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

class DrawerComponent extends StatelessWidget {
  const DrawerComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final heightScreen = MediaQuery.of(context).size.height;
    final widthScreen = MediaQuery.of(context).size.width;
    return Drawer(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        body: Column(
          children: [
            Container(
              width: widthScreen,
              height: heightScreen * 0.2,
              color: Theme.of(context).colorScheme.primary,
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Flex',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Outfit',
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Fit',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontFamily: 'Outfit',
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeScreen.heightScreen * 0.05),

            ListTile(
              title: Text(
                'Início',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: Icon(Icons.home, color: Colors.white, size: 35),
              onTap: () =>
                  Navigator.of(context).popAndPushNamed(Routes.HOME_PAGE),
            ),
            ListTile(
              title: Text(
                'Refeições Favoritas',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: Icon(
                Icons.restaurant,
                color: Colors.orangeAccent,
                size: 35,
              ),
              onTap: () =>
                  Navigator.of(context).popAndPushNamed(Routes.MY_SNACKS),
            ),
            ListTile(
              title: Text(
                'Hobbies Favoritos',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: Icon(Icons.book, color: Colors.brown, size: 35),
              onTap: () =>
                  Navigator.of(context).popAndPushNamed(Routes.MY_HOBBIES),
            ),
            SizedBox(height: heightScreen * 0.35),
            Column(
              children: [
                ListTile(
                  title: Text(
                    'Sobre o App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  leading: Icon(
                    Icons.info_outline_rounded,
                    color: Colors.white,
                    size: 35,
                  ),
                  onTap: () => Navigator.of(
                    context,
                  ).popAndPushNamed(Routes.ABOUT_SCREEN),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
