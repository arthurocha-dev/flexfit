import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import '../../data/list_pharse.dart';

class PhrasesMotivatin extends StatelessWidget {
  const PhrasesMotivatin({super.key});

  @override
  Widget build(BuildContext context) {
    final widthScreen = MediaQuery.of(context).size.width;
    return Container(
      width: widthScreen * 0.8,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Frase da vez:',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.bold,
                  fontSize: SizeScreen.heightScreen * 0.04,
                ),
              ),
            ],
          ),
          Text(
            '"${ListPharse.selectedPhrase}"',
            style: TextStyle(
              fontSize: SizeScreen.heightScreen * 0.025,
              fontFamily: 'Inter',
              fontStyle: FontStyle.italic,
            ),
            softWrap: true,
            overflow: TextOverflow.visible,
          ),
        ],
      ),
    );
  }
}
