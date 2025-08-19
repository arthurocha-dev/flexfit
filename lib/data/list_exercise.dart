import '../models/exercise.dart';

final List<Exercise> allExercises = [
  // 10 minutos -------------------------
  Exercise(
    id: 1,
    title: 'Cardio Explosivo em 10 Minutos',
    description:
        'Prepare-se para suar! Uma sessão intensa de cardio que acelera o metabolismo e queima calorias em apenas 10 minutos.',
    exerciseType: Type.tenMinutes,
    image: 'assets/images/ten_min/image1.png',
    video: 'gyF3qNNpY6E',
  ),

  Exercise(
    title: 'Queima Rápida: Full Body Cardio',
    description:
        'Treino rápido de corpo inteiro para quem quer acelerar o coração e ativar todos os músculos em pouco tempo.',
    exerciseType: Type.tenMinutes,
    image: 'assets/images/ten_min/image2.png',
    video: 'PwXUHMKamP8',
  ),

  Exercise(
    title: 'Desafio 10x10: Cardio de Alta Intensidade',
    description:
        '10 minutos, 10 movimentos. Um treino de HIIT pra fazer o suor pingar sem sair de casa.',
    exerciseType: Type.tenMinutes,
    image: 'assets/images/ten_min/image3.png',
    video: 'YRPGwprI_EU',
  ),

  Exercise(
    title: 'Cardio Intenso: Pule, Agache, Repita!',
    description:
        'Se você tem só 10 minutos, esse treino é perfeito pra ativar sua circulação e queimar gordura rapidamente.',
    exerciseType: Type.tenMinutes,
    image: 'assets/images/ten_min/image4.png',
    video: 'S_eXru31R0k',
  ),

  Exercise(
    title: 'Cardio Express para Iniciantes',
    description:
        'Um treino acessível e eficiente pra começar no mundo dos exercícios. Apenas 10 minutos por dia já fazem diferença!',
    exerciseType: Type.tenMinutes,
    image: 'assets/images/ten_min/image5.png',
    video: 'd6EX80cR_zw',
  ),

  // 15 minutos ----------------------------------
  Exercise(
    title: 'Aquecimento Turbo',
    exerciseType: Type.fifteen,
    description:
        'Treino cardiovascular curto e intenso para acelerar o ritmo cardíaco, melhorar o condicionamento físico e queimar calorias em poucos minutos.',
    image: 'assets/images/fiveteen/image1.png',
    video: 'D8nuuuUQUT0',
  ),
  Exercise(
    title: 'Explosão de Energia',
    exerciseType: Type.fifteen,
    description:
        'Exercício focado em movimentos dinâmicos que aumentam a resistência, ativam vários grupos musculares e melhoram a saúde do coração.',
    image: 'assets/images/fiveteen/imagee2.png',
    video: 'ws_SdojbWec',
  ),
  Exercise(
    title: 'Pique Total',
    exerciseType: Type.fifteen,
    description:
        'Série curta de exercícios aeróbicos para aumentar a energia, suar rápido e manter o corpo ativo mesmo na correria do dia a dia.',
    image: 'assets/images/fiveteen/image3.png',
    video: 'J212vz33gU4',
  ),
  Exercise(
    title: 'Fôlego de Aço',
    exerciseType: Type.fifteen,
    description:
        'Treino eficiente de cardio para quem busca resultados em pouco tempo, com foco em queima calórica e fortalecimento geral.',
    image: 'assets/images/fiveteen/image4.png',
    video: 'k5DKN8X5ZGE',
  ),
  Exercise(
    title: 'Treino de Milhão',
    exerciseType: Type.fifteen,
    description:
        'Movimente-se com intensidade e aproveite todos os benefícios do cardio em poucos minutos, sem precisar de equipamentos.',
    image: 'assets/images/fiveteen/image5.png',
    video: 'r4oYRXYGDuk',
  ),

  //Exercícios de 20 minutos ----------------------------------
  Exercise(
    title: 'Ritmo Total',
    exerciseType: Type.twentyMinutos,
    description:
        'Sessão intensa com foco em movimentar todo o corpo, melhorar o condicionamento e manter o fôlego sob controle por mais tempo.',
    image: 'assets/images/twenty_min/image1.png',
    video: 'NZsQfcJRkmg',
  ),
  Exercise(
    title: 'Suar é Vencer',
    exerciseType: Type.twentyMinutos,
    description:
        'Uma sequência enérgica de movimentos para ativar músculos, acelerar a respiração e sair da inércia com tudo.',
    image: 'assets/images/twenty_min/image2.png',
    video: '4sSxLiPcVEs',
  ),
  Exercise(
    title: 'Corrente de Energia',
    exerciseType: Type.twentyMinutos,
    description:
        'Treino vibrante e contínuo que eleva a pulsação e coloca o metabolismo pra trabalhar como nunca.',
    image: 'assets/images/twenty_min/image3.png',
    video: 'wOyCMOD4nds',
  ),
  Exercise(
    title: 'Desafio Relâmpago',
    exerciseType: Type.twentyMinutos,
    description:
        'Movimentos acelerados e variados que desafiam o corpo inteiro, melhoram a resistência e testam seus limites.',
    image: 'assets/images/twenty_min/image4.png',
    video: 'Tru9n5mOEAQ',
  ),
  Exercise(
    title: 'Corrida Contra o Sofá',
    exerciseType: Type.twentyMinutos,
    description:
        'Perfeito pra levantar do sedentarismo e deixar a preguiça no chinelo. Vinte minutos que mudam seu dia.',
    image: 'assets/images/twenty_min/image5.png',
    video: '1zEuC3MDRmI',
  ),

  //Exercícios de 30 minutos ----------------------------------
  Exercise(
    title: 'Impulso Final',
    exerciseType: Type.thirtyMinutes,
    description:
        'Meia hora de movimentação intensa pra dar aquele gás final no seu dia e no seu condicionamento.',
    image: 'assets/images/twirty_min/image1.png',
    video: '4sSxLiPcVEs',
  ),
  Exercise(
    title: 'Explosão de Energia',
    exerciseType: Type.thirtyMinutes,
    description:
        'Treino poderoso que mistura intensidade e constância pra ativar todo o corpo e queimar de verdade.',
    image: 'assets/images/twirty_min/image2.png',
    video: 'nbP7m0S0Ato',
  ),
  Exercise(
    title: 'Modo Batalha',
    exerciseType: Type.thirtyMinutes,
    description:
        'Uma sequência implacável que desafia sua mente e músculos a irem além do cansaço.',
    image: 'assets/images/twirty_min/image3.png',
    video: 'Urx4gMA2-Kw',
  ),
  Exercise(
    title: 'Alta Voltagem',
    exerciseType: Type.thirtyMinutes,
    description:
        'Prepare-se pra manter o ritmo lá em cima. Nada de zona de conforto aqui!',
    image: 'assets/images/twirty_min/image4.png',
    video: 'UDATUfvf9cI',
  ),
  Exercise(
    title: 'Foco Total',
    exerciseType: Type.thirtyMinutes,
    description:
        'Meia hora de concentração e movimento pra trabalhar resistência, foco e mente forte.',
    image: 'assets/images/twirty_min/image5.png',
    video: '1iwoahn72wo',
  ),
  Exercise(
    title: 'Resistência Bruta',
    exerciseType: Type.thirtyMinutes,
    description:
        'Um desafio de 30 minutos pra quem quer aumentar a capacidade física e não se render fácil.',
    image: 'assets/images/twirty_min/image6.png',
    video: 'pFvDf1dHoXo',
  ),

  //Exercício 60 minutos ----------------------------------
  Exercise(
    title: 'Inferno Cardio ',
    exerciseType: Type.sixtyMinutes,
    description:
        'Treino full body de 60 minutos pra derreter calorias e desafiar sua resistência.',
    image: 'assets/images/sixty_min/image1.png',
    video: '_cp5CMhx9Is',
  ),
  Exercise(
    title: 'Resistência Brutal ',
    exerciseType: Type.sixtyMinutes,
    description:
        'Sessão intensa com foco em força e resistência. Prepare-se pra sair pingando.',
    image: 'assets/images/sixty_min/image2.png',
    video: '9R5JJ5M7ePA',
  ),
  Exercise(
    title: 'Circuito Insano ',
    exerciseType: Type.sixtyMinutes,
    description:
        'Uma combinação maluca de exercícios que não te dá descanso. Vai encarar?',
    image: 'assets/images/sixty_min/image3.png',
    video: 'yhabVlEJePE',
  ),
  Exercise(
    title: 'Power Burn ',
    exerciseType: Type.sixtyMinutes,
    description:
        'Treino intenso que alterna cardio e força para um gasto calórico máximo.',
    image: 'assets/images/sixty_min/image4.png',
    video: 'bOIymJpPZzU',
  ),
  Exercise(
    title: 'Desafio dos 60 ',
    exerciseType: Type.sixtyMinutes,
    description:
        'Sessão completa de uma hora com foco total em resistência, foco e disciplina.',
    image: 'assets/images/sixty_min/image5.png',
    video: '2JifCqJcOyg',
  ),

  //Treino de Peito
  Exercise(
    title: 'Pec Power',
    exerciseType: Type.chest,
    description:
        'Comece ativando o peitoral com movimentos firmes. Sinta cada fibra acordando.',
    image: 'assets/images/chest_training/image1.png',
    video: 'v5Rk6Yv2VmM',
  ),
  Exercise(
    title: 'Explosão Torácica',
    exerciseType: Type.chest,
    description:
        'Aqui o foco é volume. Prepare-se pra empurrar além dos seus limites.',
    image: 'assets/images/chest_training/image2.png',
    video: 'qwx1VV9vV1A',
  ),
  Exercise(
    title: 'Peitoral de Aço',
    exerciseType: Type.chest,
    description:
        'Movimento controlado, força total. Construa definição e potência.',
    image: 'assets/images/chest_training/image3.png',
    video: 'n69-eVLtevc',
  ),
  Exercise(
    title: 'Domínio do Tronco',
    exerciseType: Type.chest,
    description:
        'Fase de resistência com foco em estabilidade e controle muscular.',
    image: 'assets/images/chest_training/image4.png',
    video: 'n69-eVLtevc',
  ),
  Exercise(
    title: 'Finalizador Brutal',
    exerciseType: Type.chest,
    description:
        'Último gás com intensidade máxima pra trabalhar até a última fibra do peito.',
    image: 'assets/images/chest_training/image5.png',
    video: 'O9K0k7fzrqU',
  ),

  //Treino de Braçoes
  Exercise(
    title: 'Treino de Braços e Ombros',
    exerciseType: Type.arms,
    description:
        'Trabalha os bíceps e pode ser feito com halteres ou sacolas com peso. Mantenha os cotovelos fixos.',
    image: 'assets/images/arms_training/image1.png',
    video: 'YJg_Por8TfI',
  ),

  Exercise(
    title: 'Tríceps em Casa',
    exerciseType: Type.arms,
    description:
        'Foca a parte de trás dos braços. Use qualquer peso firme, como garrafas ou pacotes pesados.',
    image: 'assets/images/arms_training/image2.png',
    video: 'KzBZ02EAJvE',
  ),
  Exercise(
    title: 'Tríceps Insano',
    exerciseType: Type.arms,
    description:
        'Seu tríceps vai trabalhar bem muito nesse treino. Tudo isso apenas usando seu peso corporal!',
    image: 'assets/images/arms_training/image3.png',
    video: '2cuEtbbGMUs',
  ),
  Exercise(
    title: 'Bíceps Fenômenal',
    exerciseType: Type.arms,
    description:
        'Trabalha os bíceps e pode ser feito com halteres ou sacolas com peso. Mantenha os cotovelos fixos.',
    image: 'assets/images/arms_training/image4.png',
    video: 'JyV7mUFSpXs',
  ),
  Exercise(
    title: 'Levantamento concentrado de braço',
    exerciseType: Type.arms,
    description:
        'Ajuda a fortalecer os braços com foco no controle. Qualquer peso improvisado serve.',
    image: 'assets/images/arms_training/image5.png',
    video: 'WD3FvnZpVig',
  ),

  //Treino de Abdomen
  Exercise(
    title: 'Contração Abdominal no Solo',
    exerciseType: Type.abdomen,
    description:
        'Foco total na região central do abdômen. Fortalece o core e melhora a postura. Deite-se em uma superfície confortável, flexione os joelhos e eleve o tronco lentamente, sem forçar o pescoço.',
    image: 'assets/images/abdmen/image1.png',
    video: 'T6rjxLP0S_U',
  ),

  Exercise(
    title: 'Elevação Alternada das Pernas',
    exerciseType: Type.abdomen,
    description:
        'Trabalha abdômen inferior e também ativa as pernas. Ideal para quem quer firmeza na parte de baixo da barriga. Mantenha o abdômen contraído o tempo todo e evite arquear a lombar.',
    image: 'assets/images/abdmen/image2.png',
    video: 'Y8ze0gfOQ-8',
  ),

  Exercise(
    title: 'Torções com Corpo Estendido',
    exerciseType: Type.abdomen,
    description:
        'Foca nos músculos oblíquos (lateral do abdômen). Ajuda na definição da cintura e melhora o equilíbrio. Execute com controle, girando o tronco de forma consciente.',
    image: 'assets/images/abdmen/image3.png',
    video: '1iqzlhL95cI',
  ),

  Exercise(
    title: 'Abdominal Canivete',
    exerciseType: Type.abdomen,
    description:
        'Intenso e desafiador, ativa todo o abdômen de forma dinâmica. Ideal para quem quer elevar o nível. Cuidado com a velocidade: o movimento deve ser firme, não brusco.',
    image: 'assets/images/abdmen/image4.png',
    video: 'gkTxBPuvrjU',
  ),

  Exercise(
    title: 'Abdominal com Pernas Elevadas',
    exerciseType: Type.abdomen,
    description:
        'Permite maior isolamento do abdômen superior. Ajuda na tonificação e exige controle do core. Mantenha as pernas elevadas e não force o pescoço durante a subida.',
    image: 'assets/images/abdmen/image5.png',
    video: '_4TXcvnx32E',
  ),

  //Treino de Pernas
  Exercise(
    title: 'Agachamento com Peso Corporal',
    exerciseType: Type.legs,
    description:
        'Excelente para fortalecer coxas, glúteos e panturrilhas. Pode ser feito em casa sem equipamentos. Mantenha a coluna reta, joelhos alinhados aos pés e desça com controle.',
    image: 'assets/images/legs_training/image1.png',
    video: 'euD_-qPdvUc',
  ),

  Exercise(
    title: 'Avanço com Passada Lateral',
    exerciseType: Type.legs,
    description:
        'Ajuda a trabalhar o equilíbrio e ativa bem os glúteos e parte interna das coxas. Faça em um espaço livre, dando passos firmes para o lado. Postura reta e movimentos controlados.',
    image: 'assets/images/legs_training/image2.png',
    video: 'zZD7BuDMJV8',
  ),

  Exercise(
    title: 'Subida em Superfície Elevada',
    exerciseType: Type.legs,
    description:
        'Imita o movimento de subir escadas. Trabalha bastante os glúteos e fortalece os joelhos. Use um degrau ou caixa resistente e suba alternando as pernas.',
    image: 'assets/images/legs_training/image3.png',
    video: 'Wyr6JNB74vs',
  ),

  Exercise(
    title: 'Levantamento com Peso nos Pés',
    exerciseType: Type.legs,
    description:
        'Foca na parte posterior da perna e glúteos. Pode ser feito com sacolas de arroz ou halteres. Mantenha as costas retas e evite curvar a lombar durante a descida.',
    image: 'assets/images/legs_training/image4.png',
    video: 'JAn60lqshMU',
  ),

  Exercise(
    title: 'Afastamento de Pernas com Agachamento',
    exerciseType: Type.legs,
    description:
        'Ativa a parte lateral das pernas e glúteos. Ótimo para quem quer definição e resistência. Faça movimentos firmes, mantendo os joelhos alinhados aos pés durante o agachamento.',
    image: 'assets/images/legs_training/image5.png',
    video: 'zOPTihGAito',
  ),

  //Treino de Mobilidade
  Exercise(
    title: 'Movimento Fluido de Ativação',
    exerciseType: Type.mobility,
    description:
        'Sequência leve para preparar o corpo para qualquer atividade. Estimula a consciência corporal e melhora a coordenação.',
    image: 'assets/images/mobility/image1.png',
    video: 'vsI2hNpq-g0',
  ),
  Exercise(
    title: 'Liberação de Tensão com Rotação',
    exerciseType: Type.mobility,
    description:
        'Rotação controlada que promove leveza nos movimentos e contribui para uma postura mais solta e equilibrada.',
    image: 'assets/images/mobility/image2.png',
    video: 'ZcHtlRrKz_M',
  ),
  Exercise(
    title: 'Sequência de Destravamento Corporal',
    exerciseType: Type.mobility,
    description:
        'Movimentos amplos que ajudam a reduzir rigidez e aumentam a sensação de liberdade no corpo inteiro.',
    image: 'assets/images/mobility/image3.png',
    video: 'XmaD8jne22Y',
  ),
  Exercise(
    title: 'Abertura com Controle Respiratório',
    exerciseType: Type.mobility,
    description:
        'Exercício que combina respiração e expansão de movimentos para aumentar o foco e diminuir tensões internas.',
    image: 'assets/images/mobility/image4.png',
    video: 'McsQdgh59kU',
  ),
  Exercise(
    title: 'Alongamento Ativo de Corpo Inteiro',
    exerciseType: Type.mobility,
    description:
        'Combina alongamento leve com controle motor, promovendo mais equilíbrio, presença e conexão com o próprio corpo.',
    image: 'assets/images/mobility/image5.png',
    video: 'ZBdga39XWpk',
  ),
  Exercise(
    title: 'Rotina de Reativação Suave',
    exerciseType: Type.mobility,
    description:
        'Movimentos ritmados que acordam o corpo de forma gentil, ideais para começar ou terminar o dia com bem-estar.',
    image: 'assets/images/mobility/image6.png',
    video: 'JthP9CJl58o',
  ),

  //Treino para Idosos
  Exercise(
    title: 'Movimento Suave para o Dia a Dia',
    exerciseType: Type.senior,
    description:
        'Exercício tranquilo que ajuda a manter a autonomia nas tarefas cotidianas, promovendo equilíbrio e confiança nos movimentos.',
    image: 'assets/images/elderly/image1.png',
    video: '9cKe2I-Ta14',
  ),
  Exercise(
    title: 'Ativação Leve com Apoio',
    exerciseType: Type.senior,
    description:
        'Com apoio de uma cadeira, esse exercício é ideal para quem quer se manter ativo com segurança e conforto.',
    image: 'assets/images/elderly/image2.png',
    video: 'eMWLOkvX59s',
  ),
  Exercise(
    title: 'Respiração e Movimento em Harmonia',
    exerciseType: Type.senior,
    description:
        'Exercício que combina respiração profunda com movimentos suaves, ajudando a relaxar e manter o foco.',
    image: 'assets/images/elderly/image6.png',
    video: '6PVDpWX4fnY',
  ),
  Exercise(
    title: 'Alongamento Guiado para Mobilidade',
    exerciseType: Type.senior,
    description:
        'Sequência de movimentos leves que favorecem a mobilidade e ajudam a reduzir a rigidez natural do corpo.',
    image: 'assets/images/elderly/image3.png',
    video: 'JrVyCGblQbg',
  ),
  Exercise(
    title: 'Caminhada Estacionária Segura',
    exerciseType: Type.senior,
    description:
        'Simula o caminhar de forma estável e controlada, excelente para manter o corpo ativo sem sair do lugar.',
    image: 'assets/images/elderly/image4.png',
    video: 'a-VaamxRVe0',
  ),
  Exercise(
    title: 'Rotina Matinal com Ritmo Calmo',
    exerciseType: Type.senior,
    description:
        'Perfeita para começar o dia com disposição, esta série traz leveza e melhora o bem-estar físico e mental.',
    image: 'assets/images/elderly/image5.png',
    video: 'JT1TyrLtmzM',
  ),

  //Treino para pessoas gestantes
  Exercise(
    title: 'Movimentos suaves e controlados',
    exerciseType: Type.pregnantWomen,
    description:
        'Essa atividade promove bem-estar geral, estimula a circulação e ajuda a manter o corpo ativo com suavidade. Ideal para trazer mais disposição ao longo do dia.',
    image: 'assets/images/pregnant_women/image1.png',
    video: '3RssxPFS_io',
  ),
  Exercise(
    title: 'Alongamento com respiração profunda',
    exerciseType: Type.pregnantWomen,
    description:
        'Foca na conexão entre corpo e mente por meio da respiração consciente, ajudando a reduzir o estresse e aumentar a sensação de leveza e tranquilidade.',
    image: 'assets/images/pregnant_women/image2.png',
    video: 'SSctsslEj0E',
  ),
  Exercise(
    title: 'Estabilidade e equilíbrio corporal',
    exerciseType: Type.pregnantWomen,
    description:
        'Essa prática melhora a consciência corporal e ajuda a manter o equilíbrio de forma segura e gradual, acompanhando as mudanças do corpo durante a gestação.',
    image: 'assets/images/pregnant_women/image3.png',
    video: 'k51jmDGYwmU',
  ),
  Exercise(
    title: 'Rotina de relaxamento guiado',
    exerciseType: Type.pregnantWomen,
    description:
        'Perfeita para aliviar tensões do dia a dia. Essa atividade proporciona conforto físico e mental, auxiliando também em uma melhor qualidade do sono.',
    image: 'assets/images/pregnant_women/image4.png',
    video: 'y-o9fH99VTA',
  ),
  Exercise(
    title: 'Movimento consciente em posição sentada',
    exerciseType: Type.pregnantWomen,
    description:
        'Simples, segura e eficaz, essa prática é excelente para estimular a mobilidade com conforto, promovendo uma sensação de leveza e bem-estar.',
    image: 'assets/images/pregnant_women/image5.png',
    video: 'UBU1bayg6zk',
  ),
  Exercise(
    title: 'Respiração ativa e alongamento leve',
    exerciseType: Type.pregnantWomen,
    description:
        'Combina movimentos lentos com respiração controlada, ajudando a manter a calma, a consciência do próprio corpo e a preparação para o parto.',
    image: 'assets/images/pregnant_women/image6.png',
    video: 'mv-prtXRUEI',
  ),
];
