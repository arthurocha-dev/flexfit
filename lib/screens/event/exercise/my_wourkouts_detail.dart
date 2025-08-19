import 'package:flexfit7/components/event_details/exercise/video_component.dart';
import 'package:flexfit7/models/exercise.dart';
import 'package:flexfit7/providers/list_my_workouts_provider.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyWourkoutsDetail extends StatelessWidget {
  const MyWourkoutsDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final exercise = ModalRoute.of(context)!.settings.arguments as Exercise;
    bool isOrientation =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: isOrientation
          ? null
          : AppBar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              iconTheme: IconThemeData(
                color: Theme.of(context).colorScheme.tertiary,
                size: SizeScreen.heightScreen * 0.04,
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Exercício',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(width: SizeScreen.widthScreen * 0.1),
                ],
              ),
            ),
      body: isOrientation
          ? VideoComponent()
          : SingleChildScrollView(
              child: Column(
                children: [
                  VideoComponent(),
                  Padding(
                    padding: EdgeInsets.only(
                      top: SizeScreen.heightScreen * 0.025,
                      left: 0,
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            left: SizeScreen.heightScreen * 0.03,
                          ),
                          child: Container(
                            width: SizeScreen.widthScreen * 0.8,
                            height: SizeScreen.heightScreen * 0.1,
                            child: Text(
                              exercise.title,
                              style: TextStyle(
                                fontSize: SizeScreen.heightScreen * 0.04,
                                fontFamily: 'Outifit',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: SizeScreen.heightScreen * 0.04,
                          left: SizeScreen.widthScreen * 0.06,
                        ),
                        child: Container(
                          width: SizeScreen.widthScreen * 0.85,
                          height: SizeScreen.heightScreen * 0.3,
                          child: Text(
                            exercise.description,
                            style: TextStyle(
                              fontSize: SizeScreen.heightScreen * 0.03,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: SizeScreen.heightScreen * 0.08,
                    child: ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: Text(
                              'Tem certeza que quer remover?',
                              style: TextStyle(
                                fontFamily: 'Outfit',
                                fontSize: SizeScreen.heightScreen * 0.035,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),

                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  'Não',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    color: Colors.black,
                                    fontSize: SizeScreen.heightScreen * 0.03,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Provider.of<ListMyWorkouts>(
                                    context,
                                    listen: false,
                                  ).removeExercise(exercise.id);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Exercício excluido da lista',
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontWeight: FontWeight.bold,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.tertiary,
                                              fontSize:
                                                  SizeScreen.heightScreen *
                                                  0.018,
                                            ),
                                          ),
                                        ],
                                      ),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                  Navigator.of(context).pop();
                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  'Sim',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    color: Colors.black,
                                    fontSize: SizeScreen.heightScreen * 0.03,
                                  ),
                                ),
                              ),
                            ],
                            backgroundColor: Colors.grey,
                            elevation: 7,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(context).colorScheme.tertiary,
                        textStyle: TextStyle(
                          fontSize: SizeScreen.heightScreen * 0.025,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: Text('Removes de Meus Treinos'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
