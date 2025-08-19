import 'package:flexfit7/components/home/drawer_component.dart';
import 'package:flexfit7/screens/navigatorBar/favorite_screen.dart';
import 'package:flexfit7/screens/navigatorBar/home_page.dart';
import 'package:flutter/material.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int indexPage =
      0; // o indexPage tem que ficar fora do build, pois se focar dentro o setState vai ficar reconstruindo a tela com o index zerado e o valor e vai ressetar o indexPage, ficando num tela parada sempre
  @override
  Widget build(BuildContext context) {
    // void selectedIndexPage(int index) {
    //   indexPage = index;
    // }

    final screens = [HomePage(), FavoriteScreen()]; //canais da tv

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,

      drawer: DrawerComponent(),

      body: screens[indexPage],
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 56,

          padding: EdgeInsets.all(7),
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(25),
          ),
          child: NavigationBar(
            animationDuration: Duration(seconds: 1),
            indicatorColor: Color.fromARGB(255, 36, 117, 58),
            backgroundColor: Theme.of(context).colorScheme.primary,
            selectedIndex: indexPage, // Qual botão está aceso?

            onDestinationSelected: (int index) {
              // Quando clicar em outro?
              setState(() {
                indexPage = index; // Atualiza o canal (aba)
              });
            },

            destinations: [
              // Os botões da TV
              NavigationDestination(
                icon: Icon(
                  Icons.home,
                  color: Theme.of(context).colorScheme.tertiary,
                  size: 30,
                ),
                label: '',
              ),
              NavigationDestination(
                icon: Icon(
                  Icons.favorite,
                  color: Theme.of(context).colorScheme.tertiary,
                  size: 30,
                ),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
