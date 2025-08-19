import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

class PhotoProfileEditedComponent extends StatelessWidget {
  const PhotoProfileEditedComponent({super.key});

  @override
  Widget build(BuildContext context) {
    SizeScreen.init(context);
    return Container(
      width: SizeScreen.widthScreen * 0.4,
      height: SizeScreen.heightScreen * 0.2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: Colors.grey,
      ),
      child: Stack(
        children: [
          SizedBox(
            height: SizeScreen.heightScreen * 0.18,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person, size: SizeScreen.heightScreen * 0.15),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {},
                      label: Icon(Icons.camera_alt, color: Colors.blue),
                      style: ElevatedButton.styleFrom(
                        overlayColor: Colors.black,
                        shape: CircleBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
    
  }
}
