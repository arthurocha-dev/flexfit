import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../providers/Objectives_provider_data.dart';

class ObjectivesBox extends StatelessWidget {
  const ObjectivesBox({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<ObjectivesProviderData>(context, listen: true);
    final heightScreen = MediaQuery.of(context).size.height;
    final widthScreen = MediaQuery.of(context).size.width;
    return Container(
      height: heightScreen * 0.25,
      width: widthScreen * 0.85,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(left: widthScreen * 0.01),
                child: Container(
                  child: Icon(FontAwesomeIcons.fire, size: heightScreen * 0.12),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: widthScreen * 0.28),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(
                      'Exercício:',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Inter',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(
                      '${data.exerciseTime.isEmpty ? '0' : data.exerciseTime}/${data.exerciseTimeObjective.isEmpty ? '0' : data.exerciseTimeObjective} minutos',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Inter',
                        fontSize: 17,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 15, right: 20),
                    child: Text(
                      'Alimentação:',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Inter',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(
                      '${data.snackQuantity.isEmpty ? '0' : data.snackQuantity}/${data.snackQuantityObjective.isEmpty ? '0' : data.snackQuantityObjective} refeiçoes saúdaveis',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Inter',
                        fontSize: 17,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 15, right: 20),
                    child: Text(
                      'Hobbies:',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Inter',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(
                      '${data.hobbyTime.isEmpty ? '0' : data.hobbyTime}/${data.hobbyTimeObjective.isEmpty ? '0' : data.hobbyTimeObjective} minutos',
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: 'Inter',
                        fontSize: 17,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
