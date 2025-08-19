import 'package:flexfit7/models/snack.dart';

final List<Snack> listSnack = [
  //Café da Manhã ----------------------------------------------------------------------------------
  Snack(
    title: 'Panqueca de Banana',
    description:
        'Essa panqueca de banana e ovo é bem saudável, uma receita de lanche fit, além de ser uma delícia. Ela fica bem macia, com um sabor maravilhoso de banana e é perfeita para o café da manhã ou para um lanche rápido e saudável, fica pronta em 10 minutos e você só precisa de banana, aveia e ovos, acredita? É uma receita muito fácil para quem está de dieta e precisa de um café da manhã rápido e diferente. E também é um lanche perfeito para comer no pré-treino ou pós-treino.',
    ingredients: ''' • 2 bananas médias

• 2 ovos

• 1/2 xícara de aveia em flocos (opcional)''',

    modePreparate:
        '''1 - Bata a banana, a aveia e os ovos no liquidificador ou com um mixer. Se você quiser, pode bater a mão também, mas pode ser que sua panqueca fique com um pouco de sabor de ovo, mas você pode fazer o teste.

2 - Aqueça uma frigideira antiaderente e coloque um fio de azeite ou óleo de coco.

3 - Baixe o fogo e despeje um pouquinho da massa, deixe cozinhar por 10 segundos ou até a massa começar a ficar com furinhos.

4 - Vire a panqueca usando uma espátula e cozinhe mais 10 segundos do outro lado.

5 - Se sua panqueca for mais grossa, pode demorar um pouco mais para assar de cada lado. 

6 - Sirva com mel e bananas pra decorar. Você pode também comer junto com pasta de amendoim.

7 - Agora é só aproveita''',
    category: Category.breakfast,
    image: 'assets/images/break_fest/image1.png',
  ),

  Snack(
    title: 'Crepioca de Queijo',
    description:
        'Café da manhã gostoso deixa o dia muito mais feliz. Uma alternativa ao pão é a crepioca recheada com queijo, tomate e orégano. É leve, saborosa, combina tanto com um cafezinho quanto com sucos. Você pode variar no recheio. Também vai muito bem no almoço, com uma salada verde.',
    ingredients: '''
• 1 ovo

• 2 colheres de sopa de tapioca

• 1 pitada de sal rosa

• 1 fio de azeite de oliva

• 2 fatias de queijo frescal, Minas ou gouda

• 1 colher de sopa de tomate-cereja

• Orégano a gosto''',
    modePreparate:
        ''' 1 - O ideal é utilizar goma de tapioca, pois já vem hidratada. Não é possível fazer crepioca com tapioca granulada, pérolas ou a farinha seca. Fatie o tomate-cereja bem fininho;
    2 - Em um recipiente, coloque o ovo (verifique se ele não está estragado), a tapioca e o sal. Misture bem para incorporar todos os ingredientes;

    3 - Em uma frigideira de fundo largo, aqueça um fio de azeite (deixe o fundo bem untado). Despeje a massa de crepioca e cozinhe em fogo abaixo até começar a soltar do fundo da frigideira (cerca de 1 minuto). Vire e doure o outro lado;

    4 - Em um dos lados da crepioca, coloque as duas fatias de queijo frescal (uma do lado do outro). Por cima do queijo, disponhas as fatias de tomatinho-cereja. Polvilhe o orégano (se quiser, adicione uma pitada de sal). Tampe a frigideira e cozinhe por 1 ou 2 minutos;

    5 - Assim que os tomatinhos derem uma boa murchada, desligue o fogo e dobre a crepioca ao meio (o lado sem recheio por cima do lado com recheio). Está prontinha!
    ''',
    category: Category.breakfast,
    image: 'assets/images/break_fest/image2.png',
  ),

  //Almoço --------------------------------------------------------------------------------------------------
  Snack(
    title: 'Salada de macarrão com atum light',
    description:
        'Essa salada de macarrão com atum light é uma refeição completa, leve e cheia de sabor. Combinando carboidratos complexos do macarrão integral, proteínas magras do atum e uma explosão de vegetais e temperos, ela é ideal para quem busca uma alimentação equilibrada sem abrir mão da praticidade. As ervilhas, o milho, o tomate e as nozes (opcionais) trazem textura e nutrientes extras, enquanto o molho cremoso de ricota e mostarda finaliza o prato com um toque especial e refrescante.',
    ingredients: '''
• Ingredientes de Salada


• 2 xícaras de chá de macarrão integral cozido (qualquer massa curta)

• 1/2 xícara de chá de ervilhas frescas

• 1/2 xícara de chá de milho-verde

• 1 lata de atum light (em água)

• 1 tomate picado

• 1/4 de cebola picada

• 2 colheres de sopa de salsinha

• 2 colheres de sopa de nozes picadas (opcional)

• Sal e pimenta-do-reino a gosto,

• Igredientes de Molho

• 2 colheres de sopa de azeite

• 3 colheres de sopa de creme de ricota (ou maionese light)

• 1 colher de sobremesa de mostarda dijon

• 3 colheres de sopa de leite

''',
    modePreparate: '''1 - Reúna todos os ingredientes
    2 - Em um refratário, adicione o macarrão cozido, as ervilhas, o milho-verde, o atum, o tomate, a cebola, a salsinha, as nozes e misture. Reserve

    3 - Reúna os ingredientes do molho
 
    4 - Em uma recipiente pequena, coloque o azeite, o creme de ricota, a mostarda e misture bem

    5 - Gradualmente vá acrescentando o leite e misturando bem até chegar na consistência que você desejar

    6 - Despeje o molho sobre a salada, tempere com sal, pimenta e misture bem

    7 - Agora é só servir.

    ''',
    category: Category.lunch,
    image: 'assets/images/lunch/image1.png',
  ),
  Snack(
    title: 'Berinjela refogada',
    description:
        'A berinjela refogada é uma excelente opção para quem busca uma alimentação leve, nutritiva e saborosa no horário do almoço. Rica em fibras, antioxidantes e com baixíssimo teor calórico, ela contribui para a saúde intestinal, auxilia no controle do colesterol e ainda proporciona uma boa saciedade. Além disso, seu preparo simples a torna uma alternativa prática para o dia a dia, sem abrir mão do sabor e dos benefícios nutricionais.',
    ingredients: '''• 1 berinjela

• 1 cebola descascada e cortada em cubos médios

• 1 e 1/2 colher de sopa de azeite

• 1/2 colher de chá de pimenta-síria

• 1/4 de xícara de chá de nozes picadas

• 1 colher de sopa de sal (para deixar as berinjelas de molho)

Sal a gosto para temperar''',
    modePreparate: '''
1 - Reúna os ingredientes da berinjela refogada

2 - Higienize as berinjelas, descarte o cabo e corte-as ao meio no sentido vertical

3 - Primeiramente, corte cada metade em 3 ou 4 tiras (se o legume for grande)

4 - Depois, corte as tiras em fatias de aproximadamente 2 cm

5 - Em uma tigela, coloque as berinjelas, a colher de sal e cubra com água. Reserve de molho por cerca de 10 minutos

6 - Após esse tempo, descarte a água com o auxílio de uma peneira. Deixe escorrer 

7 - Leve uma frigideira antiaderente ao fogo baixo. Quando ela estiver quente, despeje 1/2 colher de azeite, refogue a cebola com sal por 5 minutos ou até ela dourar levemente

8 - Tempere com pimenta-síria e mexa bem

9 - Quando a cebola estiver douradinha, coloque o restante do azeite e transfira a berinjela. Refogue por mais 5 minutos até ela ficar cozida

10 - Está pronto! Salpique as nozes picadas e sirva. Bom apetite!


''',
    category: Category.lunch,

    image: 'assets/images/lunch/image2.png',
  ),

  //Jantar ---------------------------------------------------------------------------------------------
  Snack(
    title: 'Frango xadrez simples e light',
    description:
        'Uma opção leve, saborosa e colorida para o jantar, o Frango Xadrez Simples e Light combina ingredientes frescos e naturais em uma explosão de texturas e nutrientes. Com peito de frango grelhado, legumes crocantes como pimentões, cenoura, brócolis e abobrinha, esse prato é finalizado com um toque de molho shoyu levemente encorpado, ideal para quem busca uma refeição saudável sem abrir mão do sabor. Perfeito para fechar o dia com conforto e nutrição equilibrada.',
    ingredients: '''• 1 cebola

• 1/2 pimentão vermelho

• 1/2 pimentão amarelo

• 1 brócolis pequeno

• 1 abobrinha média

• 300 gramas de peito de frango

• 1 cenoura cortada em rodelas

• 2 colheres de sopa de shoyu

• 4 colheres de sopa de água

• 1 colher de chá de amido de milho (ou farinha de berinjela)

• Sal e páprica a gosto''',
    modePreparate: '''
1 - Reúna todos os ingredientes

2 - Corte os legumes e o frango em pedaços médios

3 - Em uma panela com água fervendo, coloque a cenoura para cozinhar primeiro

4 - Enquanto isso, grelhe o frango com um pouco de sal e páprica em outra panela

5 - Assim que os cubos de frango estiverem grelhados, adicione o pimentão e a cebola. Deixe refogar um pouco

6 - Quando estiverem macios, acrescente o brócolis e a abobrinha. Misture e refogue mais um pouco

7 - Escorra a cenoura e junte com o frango e o restante dos ingredientes na panela. Misture bem

8 - Em um recipiente, misture o shoyu, a água e o amido de milho

9 - Para finalizar, jogue essa misturinha na panela com o frango e os legumes. Misture até incorporar bem e, se necessário, acerte o sal

10 - Agora é só servir. Bom apetite!


''',
    category: Category.dinner,
    image: 'assets/images/dinner/image1.png',
  ),
  Snack(
    title: 'Salada Italiana',
    description:
        'A salada italiana, é a opção perfeita para quem está procurando um prato único, leve e saudável. O preparo é simples e o resultado é uma saladinha muito saborosa.',
    ingredients:
        '''• 3 fatias grossas de pão toscano (pode substituir por pão italiano)

• 200 ml de água para molhar o pão

• 2 tomates médios maduros e lavados (380 gramas)

• 1 cebola roxa (130 gramas)

• 600 ml de água para deixar as rodelas de molho

• 1 pepino comum lavado (240 gramas)

• 6 folhas grandes de manjericão lavadas (se as folhas forem pequenas, 1 ramo de manjericão é suficiente)

• 100 ml de vinagre de vinho branco

• 4 colheres de sopa de azeite de oliva (ou a gosto)

• 1 colher de café de sal (ou a gosto)

• 1/2 colher de café de pimenta-do-reino (ou a gosto)''',

    modePreparate: '''
1 - Reúna os ingredientes para fazer a clássica salada italiana, também chamada de panzanella

2 - Em uma tábua, descasque e corte a cebola em rodelas nem muito finas e nem muito grossas

3 - Em uma tigela média, coloque a água e 1 colher de vinagre de vinho. Utilize a ponta dos dedos para tirar cada camada da cebola. Deixe de molho por cerca de 30 minutos para o gosto forte ficar suavizado (se preferir, você também pode pular esse passo, porém a sua salada ficará mais intensa)

4 - Em outro recipiente, coloque 250 ml de água e 1 colher de vinho branco. Misture e pincele a mistura por cima das fatias de pães para deixá-los úmidos

5 - Na tábua limpa, corte os tomates em cubos médios. O tomate deve estar maduro, mas não ao ponto de molho de tomate. Caso não goste, você pode retirar as sementes da fruta, mas não é necessário. Reserve. Para cortar o pepino, retire algumas tiras da casca com a faca

6 - Descarte a água do molho das rodelas de cebola e junte os tomates picados com os pepinos em rodelas. Fatie as folhas de manjericão e coloque na salada

7 - Despedace o pão em pedacinhos grosseiros, junte na salada. Tempere com azeite de oliva, pimenta-do-reino e sal. Misture com duas colheres e leve para a geladeira por cerca de 30 minutos

8 - Sirva essa deliciosa e refrescante salada com o acompanhamento de sua preferência ou como entrada de uma refeição. Bom apetite!

''',
    category: Category.dinner,
    image: 'assets/images/dinner/image2.png',
  ),

  //Lanches --------------------------------------------------------------------------------------------
  Snack(
    title: 'Pão de aveia',
    description:
        '''Pão de aveia, sinônimo de sabor e praticidade, não é mesmo? Aprenda agora mesmo como fazer essa delícia, que além de fácil, é um lanche supersaudável.

''',
    ingredients: '''
• 1 e 1/4 de xícara de chá de leite morno

• 1/4 de xícara de chá de azeite (ou óleo)

• 1 envelope de fermento biológico seco

• 1/4 de xícara de chá de açúcar

• 2 ovos

• 1 e 1/2 xícara de chá de farinha de trigo

• 1 e 1/2 xícara de chá de farelo de aveia

• 1 colher de chá de sal''',
    modePreparate: '''
1 - Reúna todos os ingredientes

2 - Em um recipiente, adicione o leite, o azeite, o fermento, o açúcar, os ovos e misture bem

3 - Coloque a farinha, a aveia, o sal e misture até ficar uma massa mole

4 - Escolha uma forma que caiba na airfryer, unte com manteiga, polvilhe com farinha e despeje a massa

5 - Coloque na airfryer e deixe assar por cerca de 10 minutos a 80 ºC

6 - Aumente a temperatura para 160 ºC e deixe mais 15 minutos

7 - Agora é só servir. Bom apetite



''',
    category: Category.snack,
    image: 'assets/images/snack/image1.png',
  ),

  Snack(
    title: 'Biscoito de Aveia e Banana',
    description:
        '''No debate eterno entre “biscoito” ou “bolacha”, uma coisa é certa: ambos são deliciosos e têm um lugar especial no paladar dos brasileiros. Mas, embora seja uma presença constante em lares de todas as as regiões, nem todas as opções são nutritivas e boas para a saúde. ''',
    ingredients: '''• 2 bananas maduras amassadas

• 1 xícara de aveia em flocos

• 1/4 xícara de uvas-passas (opcional)

• 1 colher de chá de canela em pó 

''',
    modePreparate: '''
1 - Pré-aqueça o forno a 180°C e forre uma assadeira com papel manteiga 

2 - Em uma tigela, misture todos os ingredientes até obter uma massa homogênea

3 - Faça pequenas bolinhas com a massa e achate-as na assadeira.  

4 - Asse por cerca de 15 minutos ou até que os biscoitos estejam levemente dourados 

5 - Deixe esfriar antes de servir. 

6 - Se Sirva!


''',
    category: Category.snack,
    image: 'assets/images/snack/image2.png',
  ),

  //Sobremessas ----------------------------------------------------------------------------------------------
  Snack(
    title: 'Mousse de Iorgute',
    description: 'Sobremesa leve e doce na medida.',
    ingredients: '''• 1 caixa de gelatina sem adição de açúcar
• 1 iogurte magro

• 1 maçã sem casca

• Sementes a gosto

• Morangos''',
    modePreparate:
        '''1 - Preparar a gelatina e levar ao frigorífico até atingir a consistência das claras de ovo.

2 - Na liquidificadora, bater a gelatina, o iogurte, a maçã e as sementes.

3 - Dividir em taças e levar ao frigorífico.

4 - Decorar com morangos, sementes e frutos secos (opcional).
''',
    category: Category.dessert,
    image: 'assets/images/dessert/image1.png',
  ),
  Snack(
    title: 'Bolo de Caneca Suadável',
    description:
        'Perfeito para quando bate aquela vontade de um docinho, mas sem sair da linha. Esse bolo de caneca é feito com ingredientes saudáveis, é sem farinha refinada e não leva açúcar industrializado. Fica pronto rapidinho no micro-ondas e é ideal para o café da manhã, lanche ou sobremesa rápida. Tudo isso com sabor e textura incríveis!',
    ingredients: '''
• 1 ovo

• 1 colher (chá) de cacau em pó (opcional, para versão chocolatuda)

• 1 banana madura amassada

• 1/2 colher (chá) de fermento em pó

• 2 colheres (sopa) de aveia em flocos finos

• Canela a gosto (opcional)


''',
    modePreparate:
        '''1 - Em uma caneca grande (mínimo 300 ml), amasse a banana e misture o ovo até ficar homogêneo.

2 - Adicione a aveia, o cacau (se usar), a canela e misture bem.

3 - Por último, adicione o fermento e mexa delicadamente.

4 - Leve ao micro-ondas por 2 minutos em potência alta.

5 - Espere esfriar levemente e aproveite!''',
    category: Category.dessert,
    image: 'assets/images/dessert/image2.png',
  ),

  //Bebidas --------------------------------------------------------------------------------------------------
  Snack(
    title: 'Vitamina de abacate e hortelã',
    description: 'Beb.',
    ingredients: '''1 abacate

• 5 folhas frescas de hortelã

• 1 copo de leite

• 2 colheres de açúcar''',
    modePreparate:
        'Bata todos os ingredientes no liquidificador e sirva gelado..',
    category: Category.vitamins,
    image: 'assets/images/vitamins/image1.png',
  ),
  Snack(
    title: 'Vitamina de Morango e Aveia',
    description: 'Bebida refrescante e nutritiva.',
    ingredients: '''• 5 morangos
• 1 copo de leite

• 2 colheres de açúcar

• 1 colher de sopa de aveia em pó''',
    modePreparate:
        'Bata todos os ingredientes no liquidificador e sirva gelado.',
    category: Category.vitamins,
    image: 'assets/images/vitamins/image2.png',
  ),
];
