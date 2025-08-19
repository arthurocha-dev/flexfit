import 'package:flexfit7/components/home/drawer_component.dart';
import 'package:flexfit7/components/home/objectives_box.dart';
import 'package:flexfit7/components/home/option_actions_two.dart';
import 'package:flexfit7/components/home/options_actions.dart';
import 'package:flexfit7/components/home/phrases_motivatin.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flexfit7/utils/routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldkey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    SizeScreen.init(context);
    return Scaffold(
      key: _scaffoldkey,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.tertiary,
          size: SizeScreen.heightScreen * 0.04,
        ),

        backgroundColor: Theme.of(context).colorScheme.secondary,
        title: Padding(
          padding: EdgeInsets.only(
            top: SizeScreen.heightScreen * 0.02,
            left: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Flex',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Outfit',
                  fontSize: SizeScreen.heightScreen * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Fit',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontFamily: 'Outfit',
                  fontSize: SizeScreen.heightScreen * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      drawer: DrawerComponent(),
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  OptionsActions(
                    fn: () {
                      Navigator.of(context).pushNamed(Routes.EXERCISE_PAGE);
                    },
                    icon: FontAwesomeIcons.dumbbell,
                    text: 'Exercícios',
                  ),
                  OptionsActions(
                    fn: () =>
                        Navigator.of(context).pushNamed(Routes.SNACK_SCREEN),
                    icon: FontAwesomeIcons.appleWhole,
                    text: 'Alimentação',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                OptionsActionsTwo(
                  fn: () => Navigator.of(context).pushNamed(Routes.MY_WORKOUTS),
                  icon: FontAwesomeIcons.person,
                  text: 'Meus Treinos',
                ),
                OptionsActionsTwo(
                  fn: () => Navigator.of(
                    context,
                  ).pushNamed(Routes.ACTIVITIES_MENTAL_LIST),
                  icon: Icons.psychology,
                  text: 'Saúde Mental',
                ),
              ],
            ),
            SizedBox(height: 20),
            InkWell(
              onTap: () =>
                  Navigator.of(context).pushNamed(Routes.OBJECTIVES_SCREEN),

              child: ObjectivesBox(),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 25),
              child: PhrasesMotivatin(),
            ),
          ],
        ),
      ),
    );
  }
}
