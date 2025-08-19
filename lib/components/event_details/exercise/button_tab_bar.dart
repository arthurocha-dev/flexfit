import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';

class MyButtonTabBar extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final heightScreen = MediaQuery.of(context).size.height;
    final widthScreen = MediaQuery.of(context).size.width;
    return ButtonsTabBar(
      backgroundColor: Color.fromARGB(255, 36, 117, 58),
      unselectedBackgroundColor: Theme.of(context).primaryColor,
      splashColor: Color.fromARGB(255, 64, 209, 103),
      contentPadding: EdgeInsets.all(8),
      width: widthScreen * 0.3,
      height: heightScreen * 0.07,
      elevation: 6,
      buttonMargin: EdgeInsets.all(10),
      contentCenter: true,
      unselectedLabelStyle: TextStyle(
        color: Colors.white,
        fontFamily: 'Inter',
        fontWeight: FontWeight.bold,
      ),
      labelStyle: TextStyle(
        color: Colors.white,
        fontFamily: 'Inter',
        fontWeight: FontWeight.bold,
        fontSize: heightScreen * 0.02,
      ),

      tabs: [
        Tab(text: '10 min'),
        Tab(text: '15 min'),
        Tab(text: '20 min'),
        Tab(text: '30 min'),
        Tab(text: '60 min'),
        Tab(text: 'Peito'),
        Tab(text: 'Costas'),
        Tab(text: 'Braços'),
        Tab(text: 'Abdômen'),
        Tab(text: 'Pernas'),
        Tab(text: 'Mobilidade',),
        Tab(text: 'Idosos',)
      ],
    );
  }
}
