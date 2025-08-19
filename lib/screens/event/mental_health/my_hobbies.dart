import 'package:flexfit7/components/home/drawer_component.dart';
import 'package:flexfit7/models/mental.dart';
import 'package:flexfit7/providers/list_my_hobbies_provider.dart';
import 'package:flexfit7/utils/routes.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyHobbies extends StatelessWidget {
  const MyHobbies({super.key});

  @override
  Widget build(BuildContext context) {
    final hobbieProvider = Provider.of<ListMyHobbiesProvider>(
      context,
      listen: true,
    );
    final List<Mental> listHobbiesProvider = hobbieProvider.listMentalProvider;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.tertiary,
          size: SizeScreen.heightScreen * 0.04,
        ),
        backgroundColor: Theme.of(context).colorScheme.secondary,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hobbies Favoritos',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(width: SizeScreen.widthScreen * 0.1),
          ],
        ),
      ),
      drawer: DrawerComponent(),
      body: listHobbiesProvider.isEmpty
          ? Center(
              child: Text(
                'Nenhum Hobby adicionado',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            )
          : ListView.builder(
              itemCount: listHobbiesProvider.length,
              itemBuilder: (context, index) => InkWell(
                onTap: () => Navigator.of(context).pushNamed(
                  Routes.MY_HOBBIES_DETAIL,
                  arguments: listHobbiesProvider[index],
                ),
                child: Container(
                  width: SizeScreen.heightScreen * 0.9,
                  height: SizeScreen.heightScreen * 0.25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: EdgeInsets.all(12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      children: [
                        Image.asset(
                          listHobbiesProvider[index].image,
                          width: SizeScreen.widthScreen,
                          fit: BoxFit.cover,
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                            bottom: SizeScreen.heightScreen * 0.03,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: SizeScreen.widthScreen * 0.4,
                                height: SizeScreen.heightScreen * 0.04,
                                color: Colors.black87,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: SizeScreen.widthScreen * 0.05,
                                  ),
                                  child: Text(
                                    listHobbiesProvider[index].title,
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
