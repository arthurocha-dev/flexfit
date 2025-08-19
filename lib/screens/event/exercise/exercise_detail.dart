import 'package:flexfit7/components/event_details/exercise/video_component.dart';
import 'package:flexfit7/models/exercise.dart';
import 'package:flexfit7/providers/list_my_workouts_provider.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class ExerciseDetail extends StatefulWidget {
  const ExerciseDetail({super.key});

  @override
  State<ExerciseDetail> createState() => _ExerciseDetailState();
}

class _ExerciseDetailState extends State<ExerciseDetail> {
  @override
  void initState() {
    super.initState();
    _loadProviderData();
  }

  void _loadProviderData() async {
    await Provider.of<ListMyWorkouts>(
      context,
      listen: false,
    ).loadExerciseFromDb();
  }


  late bool isClickedButtonFavorite = false;
  @override
  Widget build(BuildContext context) {
    SizeScreen.init(context);

    final exercise = ModalRoute.of(context)!.settings.arguments as Exercise;
    bool isOrientationScreen =
        MediaQuery.orientationOf(context) == Orientation.landscape;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: isOrientationScreen
          ? null
          : AppBar(
              iconTheme: IconThemeData(
                color: Theme.of(context).colorScheme.tertiary,
                size: SizeScreen.heightScreen * 0.05,
              ),
              backgroundColor: Theme.of(context).colorScheme.primary,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 60),
                    child: Icon(
                      FontAwesomeIcons.dumbbell,
                      color: Theme.of(context).colorScheme.tertiary,
                      size: SizeScreen.heightScreen * 0.05,
                    ),
                  ),
                ],
              ),
            ),
      body: SingleChildScrollView(
        child: isOrientationScreen
            ? VideoComponent()
            : Column(
                children: [
                  VideoComponent(),
                  SizedBox(height: SizeScreen.heightScreen * 0.05),
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          left: SizeScreen.widthScreen * 0.05,
                        ),
                        child: Container(
                          width: SizeScreen.widthScreen * 0.85,
                          height: SizeScreen.heightScreen * 0.1,
                          child: Text(
                            exercise.title,
                            style: TextStyle(
                              fontSize: SizeScreen.heightScreen * 0.04,
                              fontFamily: 'Outifit',
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.visible,
                            softWrap: true,
                          ),
                        ),
                      ),
                    ],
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
                        Provider.of<ListMyWorkouts>(
                          context,
                          listen: false,
                        ).addList(
                          context: context,
                          idAdd: exercise.id,
                          titleAdd: exercise.title,
                          exerciseTypeAdd: exercise.exerciseType,
                          descriptionAdd: exercise.description,
                          imageAdd: exercise.image,
                          videoAdd: exercise.video,

                        );
                        
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(context).colorScheme.tertiary,
                        elevation: 5,

                        textStyle: TextStyle(
                          fontSize: SizeScreen.heightScreen * 0.025,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      child: Text('Adicionar a Meus Treinos'),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
