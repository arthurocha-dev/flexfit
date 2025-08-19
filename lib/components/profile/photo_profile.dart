import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

class PhotoProfile extends StatelessWidget {
  const PhotoProfile({super.key});

  @override
  Widget build(BuildContext context) {
    SizeScreen.init(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: SizeScreen.widthScreen * 0.4,
          height: SizeScreen.heightScreen * 0.2,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: Colors.grey,
          ),
          child: SizedBox(
            height: SizeScreen.heightScreen * 0.18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person, size: SizeScreen.heightScreen * 0.15),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
