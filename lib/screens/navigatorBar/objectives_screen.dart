import 'package:flexfit7/components/form.dart';
import 'package:flexfit7/components/home/objectives_box.dart';
import 'package:flexfit7/providers/Objectives_provider_data.dart';
import 'package:flexfit7/utils/routes.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';


class ObjectivesScreen extends StatefulWidget {
  const ObjectivesScreen({super.key});

  @override
  State<ObjectivesScreen> createState() => _ObjectivesScreenState();
}

class _ObjectivesScreenState extends State<ObjectivesScreen> {
  final TextEditingController _inputExercise = TextEditingController();
  final TextEditingController _inputSnack = TextEditingController();
  final TextEditingController _inputBrain = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final data = Provider.of<ObjectivesProviderData>(context, listen: false);
    SizeScreen.init(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.tertiary,
          size: SizeScreen.heightScreen * 0.04,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.track_changes_sharp,
              size: SizeScreen.heightScreen * 0.065,
            ),
            SizedBox(width: SizeScreen.widthScreen * 0.08),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: SizeScreen.heightScreen * 0.05),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [ObjectivesBox()],
            ),

            SizedBox(height: SizeScreen.heightScreen * 0.05),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  MyFormInput(
                    iconInput: FontAwesomeIcons.fire,
                    titleInput: 'Tempo de Exercício',
                    subtileInput: 'ex 17',
                    input: _inputExercise,
                  ),
                  

                  MyFormInput(
                    iconInput: FontAwesomeIcons.bowlFood,
                    titleInput: 'Quantidade de Refeições',
                    subtileInput: 'ex: 3',
                    input: _inputSnack,
                  ),

                  MyFormInput(
                    iconInput: FontAwesomeIcons.brain,
                    titleInput: 'Tempo cuidando da Saúde Mental ',
                    subtileInput: 'ex: 20',
                    input: _inputBrain,
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeScreen.heightScreen * 0.03),

            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Provider.of<ObjectivesProviderData>(
                    context,
                    listen: false,
                  ).update(
                    newExerciseTime: _inputExercise.text,
                    newExerciseTimeObjective: data.exerciseTimeObjective,
                    newSnackQuantity: _inputSnack.text,
                    newSnackQuantityObjective: data.snackQuantityObjective,
                    newHobbyTime: _inputBrain.text,
                    newHobbyTimeObjective: data.hobbyTimeObjective,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Alterações Salvas',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.tertiary,
                          fontSize: SizeScreen.heightScreen * 0.018,
                        ),
                      ),
                    ),
                  );
                  Navigator.of(context).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.tertiary,
              ),
              child: Text(
                'Salvar Alterações',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Inter',
                  fontSize: SizeScreen.heightScreen * 0.025,
                ),
              ),
            ),
            TextButton(
              style: ButtonStyle(splashFactory: NoSplash.splashFactory),

              onPressed: () =>
                  Navigator.of(context).pushNamed(Routes.ADJUST_OBJECTIVES),
              child: Container(
                height: SizeScreen.heightScreen * 0.05,
                child: Column(
                  children: [
                    Text(
                      'Ajustar Metas',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: SizeScreen.heightScreen * 0.005,
                          width: SizeScreen.widthScreen * 0.23,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: SizeScreen.heightScreen * 0.2),
          ],
        ),
      ),
    );
  }
}
