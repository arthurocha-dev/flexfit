import 'package:flexfit7/components/form.dart';
import 'package:flexfit7/components/home/objectives_box.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import '../../providers/Objectives_provider_data.dart';

class AjustedObjectives extends StatefulWidget {
  const AjustedObjectives({super.key});

  @override
  State<AjustedObjectives> createState() => _AjustedObjectivesState();
}

class _AjustedObjectivesState extends State<AjustedObjectives> {
  final TextEditingController _inputExercise = TextEditingController();
  final TextEditingController _inputSnack = TextEditingController();
  final TextEditingController _inputBrain = TextEditingController();
  final _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final data = Provider.of<ObjectivesProviderData>(context, listen: false);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.tertiary,
          size: SizeScreen.heightScreen * 0.04,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Ajustar Metas',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(width: SizeScreen.widthScreen * 0.1),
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
              key: _key,
              child: Column(
                children: [
                  MyFormInput(
                    iconInput: FontAwesomeIcons.fire,
                    titleInput: 'Definir Meta de Exercício',
                    subtileInput: 'ex 20',
                    input: _inputExercise,
                  ),

                  MyFormInput(
                    iconInput: FontAwesomeIcons.bowlFood,
                    titleInput: 'Definir Meta de Refeições',
                    subtileInput: 'ex: 5',
                    input: _inputSnack,
                  ),

                  MyFormInput(
                    iconInput: FontAwesomeIcons.brain,
                    titleInput: 'Definir Meta da Saúde Mental ',
                    subtileInput: 'ex: 30',
                    input: _inputBrain,
                  ),
                ],
              ),
            ),

            SizedBox(height: SizeScreen.heightScreen * 0.2),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 7,
        onPressed: () {
          if (_key.currentState!.validate()) {
            Provider.of<ObjectivesProviderData>(context, listen: false).update(
              newExerciseTime: data.exerciseTime,
              newExerciseTimeObjective: _inputExercise.text,
              newSnackQuantity: data.snackQuantity,
              newSnackQuantityObjective: _inputSnack.text,
              newHobbyTime: data.hobbyTime,
              newHobbyTimeObjective: _inputBrain.text,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Metas Salvar',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.tertiary,
                        fontSize: SizeScreen.heightScreen * 0.018,
                      ),
                    ),
                  ],
                ),
                duration: Duration(seconds: 2),
              ),
            );
            Navigator.of(context).pop();
          }
        },
        child: Icon(Icons.save),
      ),
    );
  }
}
