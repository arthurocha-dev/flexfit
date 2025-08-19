import 'dart:math';

class ListPharse {
 static final List<String> phrasesListe = [
    'O sucesso é a soma de pequenos esforços repetidos dia após dia.',
    'Transforme seu eu quero em eu posso e veja a mágica acontecer.',
    'A disciplina é o caminho para alcançar seus objetivos e se sentir bem consigo mesmo.',
    'Lembre-se: você é mais forte do que qualquer vontade de comer algo que não te faz bem.',
    'Acredite na transformação que está pelo caminho e abrace cada mudança.',
    'Seu corpo é seu templo; trate-o com cuidado e respeito.',
    'Você não precisa de uma nova dieta. Precisa de um novo relacionamento com a comida.',
    'Treinar é aceitar a dor de agora pra evitar a dor do futuro',
    'A disciplina que você evita hoje é o preço da liberdade que você quer amanhã',
    'Não é sobre motivação. É sobre fazer mesmo quando não está com vontade',
    'Seu corpo não precisa de intensidade. Precisa de frequência.',
    'Ter saúde mental não é ser feliz o tempo todo, é saber o que fazer quando não está.',
    'Descansar não é parar. É preparar-se pra continuar.',
    'A vida cobra juros de quem deixa tudo pra depois',
    'Ser maduro é fazer o que precisa ser feito mesmo quando ninguém está olhando.',
    'O processo é lento, mas desistir não acelera',
    'Saúde é o que interessa o resto não tem pressa.',
    'A serenidade da mente influencia mais na saúde do corpo físico do que a maioria possa acreditar.',
  ];

  static final String selectedPhrase = phrasesListe[Random().nextInt(phrasesListe.length)];
}
