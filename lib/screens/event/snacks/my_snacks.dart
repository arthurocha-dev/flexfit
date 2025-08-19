import 'package:flexfit7/components/home/drawer_component.dart';
import 'package:flexfit7/models/snack.dart';
import 'package:flexfit7/providers/list_my_snacks_provider.dart';
import 'package:flexfit7/utils/routes.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MySnacks extends StatelessWidget {
  const MySnacks({super.key});

  @override
  Widget build(BuildContext context) {
    final snackProvider = Provider.of<ListMySnacksProvider>(
      context,
      listen: true,
    );
    final List<Snack> listSnackProvider = snackProvider.listSnackProvider;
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
              'Receitas Favoritos',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(width: SizeScreen.widthScreen * 0.1),
          ],
        ),
      ),
      drawer: DrawerComponent(),

      body: listSnackProvider.isEmpty
          ? Center(
              child: Text(
                'Nenhuma Receita adicionada',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            )
          : ListView.builder(
              itemCount: listSnackProvider.length,
              itemBuilder: (context, index) => InkWell(
                onTap: () => Navigator.of(context).pushNamed(
                  Routes.MY_SNACK_DETAIL,
                  arguments: listSnackProvider[index],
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
                          listSnackProvider[index].image,
                          width: SizeScreen.widthScreen,
                          fit: BoxFit.cover,
                        ),
                        Padding(
                          padding: EdgeInsets.only(),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: SizeScreen.widthScreen * 1,
                                height: SizeScreen.heightScreen * 0.04,
                                color: Colors.black87,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: SizeScreen.widthScreen * 0.05,
                                  ),
                                  child: Text(
                                    listSnackProvider[index].title,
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
