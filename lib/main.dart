import 'package:flexfit7/controller/sqlite_controller.dart';
import 'package:flexfit7/providers/list_my_hobbies_provider.dart';
import 'package:flexfit7/providers/list_my_snacks_provider.dart';
import 'package:flexfit7/providers/list_my_workouts_provider.dart';
import 'package:flexfit7/screens/about.dart';
import 'package:flexfit7/screens/event/mental_health/list_activities.dart';
import 'package:flexfit7/screens/event/mental_health/mental_detail.dart';
import 'package:flexfit7/screens/event/mental_health/my_hobbies.dart';
import 'package:flexfit7/screens/event/mental_health/my_hobbies_detail.dart';
import 'package:flexfit7/screens/event/snacks/my_snack_detail.dart';
import 'package:flexfit7/screens/event/snacks/my_snacks.dart';
import 'package:flexfit7/screens/event/snacks/snack_detail.dart';
import 'package:flexfit7/screens/event/snacks/snack_list.dart';
import 'package:flexfit7/screens/navigatorBar/ajusted_objectives.dart';
import 'package:flexfit7/screens/navigatorBar/home_page.dart';
import 'package:flexfit7/screens/event/exercise/my_workouts.dart';
import 'package:flexfit7/screens/event/exercise/my_wourkouts_detail.dart';
import 'package:flexfit7/screens/navigatorBar/objectives_screen.dart';
import 'package:flexfit7/utils/routes.dart';

import 'package:provider/provider.dart';
import 'package:flexfit7/screens/event/exercise/exercise_detail.dart';
import 'package:flexfit7/screens/event/exercise/exercise_screen.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'providers/Objectives_provider_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SqliteController().initDb();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ObjectivesProviderData()),
        ChangeNotifierProvider(create: (_) => ListMyWorkouts()),
        ChangeNotifierProvider(create: (_) => ListMyHobbiesProvider()),
        ChangeNotifierProvider(create: (_) => ListMySnacksProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SizeScreen.init(context);
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Outfit',
        textTheme: ThemeData.dark().textTheme.copyWith(
          titleLarge: TextStyle(
            color: Colors.white,
            fontFamily: 'Outfit',
            fontSize: SizeScreen.heightScreen * 0.035,
            fontWeight: FontWeight.bold,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF34A853),
          primary: const Color(0xFF34A853),
          secondary: Color(0xFF2F2E41),
          tertiary: Colors.white,
        ),
      ),

      home: HomePage(),

      debugShowCheckedModeBanner: false,
      routes: {
        Routes.EXERCISE_PAGE: (context) => ExercisePage(),
        Routes.EXERCISE_DETAIL: (context) => ExerciseDetail(),
        Routes.OBJECTIVES_SCREEN: (context) => ObjectivesScreen(),
        Routes.SNACK_SCREEN: (context) => SnackList(),
        Routes.SNACK_DETAIL: (context) => SnackDetail(),
        Routes.ACTIVITIES_MENTAL_LIST: (context) => ListActivities(),
        Routes.MENTAL_DETEAIL: (context) => MentalDetail(),
        Routes.ADJUST_OBJECTIVES: (context) => AjustedObjectives(),
        Routes.MY_WORKOUTS: (context) => MyWorkoutsScreen(),
        Routes.MY_WORKOUTS_DETAIL: (context) => MyWourkoutsDetail(),
        Routes.MY_HOBBIES: (context) => MyHobbies(),
        Routes.MY_HOBBIES_DETAIL: (context) => MyHobbiesDetail(),
        Routes.MY_SNACKS: (context) => MySnacks(),
        Routes.MY_SNACK_DETAIL: (context) => MySnackDetail(),
        Routes.ABOUT_SCREEN: (context) => AboutScreen(),
        Routes.HOME_PAGE: (context) => HomePage(),
      },
    );
  }
}
