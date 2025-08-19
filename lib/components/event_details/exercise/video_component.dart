import 'package:flexfit7/models/exercise.dart';
import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class VideoComponent extends StatefulWidget {
  const VideoComponent({super.key});

  @override
  State<VideoComponent> createState() => _VideoComponentState();
}

class _VideoComponentState extends State<VideoComponent> {
  // Controlador que gerencia o vídeo: play, pause, carregar, tempo atual, etc.
  late YoutubePlayerController _controller;

  // O exercício que será exibido na tela, passado pela navegação e prepara pra ser atribuida um valor(ModalRoute)
  late Exercise exercise;

  // Flag pra garantir que `didChangeDependencies` rode apenas uma vez
  bool isInit = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Pega os argumentos da rota (o exercício selecionado), mas só na primeira vez
    if (!isInit) {
      exercise =
          ModalRoute.of(context)!.settings.arguments
              as Exercise; // pega o exercicio(argumento) passado pelo Navigator

      _controller = YoutubePlayerController(
        params: YoutubePlayerParams(
          loop: false,
          showVideoAnnotations: true,
          captionLanguage: 'pt-br',
          color: 'green',
          showFullscreenButton: true,
        ),
      ); // Inicializa o controlador do YouTube

      // Carrega o vídeo com base no ID vindo do exercício
      _controller.loadVideoById(videoId: exercise.video);

      isInit =
          true; // atualiza pra true pra não ficar inicializando num looping
    }

    // Obs: isso tudo está em `didChangeDependencies` porque `ModalRoute.of(context)`
    // precisa do contexto completamente carregado. Não funcionaria no `initState()`.
  }

  // Esse método é chamado quando o widget for destruído (por exemplo, ao sair da tela)
  // Fecha o controlador para evitar vazamento de memória
  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        final isLandscape = orientation == Orientation.landscape;

        // Retorna o widget que renderiza o player com base no controlador
        return YoutubePlayerScaffold(
          controller: _controller,
          builder: (context, player) {
            return isLandscape
                ? player // Exibe o player do YouTube
                : SizedBox(
                    height: 200,
                    width: SizeScreen.widthScreen,
                    child: player,
                  );
          },
        );
      },
    );
  }
}


// não envolva o YoutubePlayerScaffold com um container, por que se vc não adaptar definir o tamanho dele em diferentes
// orientções, ele vai: 🔁 Quando você girava a tela (de paisagem pra retrato), o layout mudava... mas o Container continuava com as dimensões anteriores!

