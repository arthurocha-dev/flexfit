import 'package:flexfit7/components/home/drawer_component.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget _aboutComponents(String title, String decription) {
      return Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Inter',
                        fontSize: SizeScreen.heightScreen * 0.03,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            Text(
              decription,
              style: TextStyle(
                color: Theme.of(context).colorScheme.tertiary,
                fontFamily: 'Inter',
                fontSize: SizeScreen.heightScreen * 0.025,
              ),
              softWrap: true,
              overflow: TextOverflow.visible,
            ),
            SizedBox(height: SizeScreen.heightScreen * 0.05),
          ],
        ),
      );
    }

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
            Text('Sobre o app', style: Theme.of(context).textTheme.titleLarge),
            SizedBox(width: SizeScreen.widthScreen * 0.12),
          ],
        ),
      ),
      drawer: DrawerComponent(),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              _aboutComponents('Nome do App', 'FlexFit'),
              _aboutComponents('Versão do App', 'Versão 1.0.0'),
              _aboutComponents(
                'Descrição',
                '''FlexFit é um aplicativo feito para quem vive na correria e acaba deixando a saúde de lado. Com treinos rápidos, receitas saudáveis e atividades de bem-estar mental, o app oferece um empurrão inicial pra quem quer começar a se cuidar — mesmo que só por 10 minutos por dia.

Ideal para pessoas sedentárias e com pouco tempo, o FlexFit mostra que dá sim pra criar hábitos saudáveis sem complicação. Você escolhe o que quer melhorar — corpo, mente ou alimentação — e o app te ajuda a dar os primeiros passos.

E o melhor: tudo foi pensado pra funcionar até sem internet. Se quiser ir além depois, o FlexFit vai com você.

O protótipo inicial do FlexFit foi desenvolvido no ano de 2024, por Arthur Rocha, Thiago Victor, Venâncio Rodrigues e Victor Natã, como forma de trabalho escolar do curso de Informática passado pelo professor e coordenador Aloísio Sousa, na escola profisionalizante Luiza de Teodoro Vieira, localizado na cidade de Pacatuba, Ceára.
''',
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Informações do desenvolvedor',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Inter',
                      fontSize: SizeScreen.heightScreen * 0.03,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Arthur Rocha da Silva Alves',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.tertiary,
                      fontFamily: 'Inter',
                      fontSize: SizeScreen.heightScreen * 0.025,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'arthurocha.tecinfor@gmail.com',
                    softWrap: true,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.tertiary,
                      fontFamily: 'Inter',
                      fontSize: SizeScreen.heightScreen * 0.025,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      'linkedin.com/in/arthurochadev7',
                      overflow: TextOverflow.visible,
                      softWrap: true,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.tertiary,
                        fontFamily: 'Inter',
                        fontSize: SizeScreen.heightScreen * 0.025,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30),

              _aboutComponents(
                'Licença de Uso',
                'Este aplicativo é de uso exclusivo, desenvolvido por Arthur Rocha. O código-fonte não está disponível publicamente.',
              ),

              _aboutComponents(
                'Agradecimentos',
                'Queria agredeecer ao meu amigo Thiago Victor, por me ajudar a decidir o design da tela principal(Home) do aplicativo. ',
              ),

              Container(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
