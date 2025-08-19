import 'package:flutter/widgets.dart';

class SizeScreen {
  static late double heightScreen;
  static late double widthScreen;

  static void init(BuildContext context) {
    heightScreen = MediaQuery.of(context).size.height;
    widthScreen = MediaQuery.of(context).size.width;
  }
}
