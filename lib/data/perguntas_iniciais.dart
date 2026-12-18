/// Banco de perguntas de exemplo sobre código da estrada.
/// Foram evitados valores legais específicos (limites de velocidade,
/// taxas de álcool, multas), porque variam.
/// Para acrescentar uma pergunta, copie uma linha `PerguntaModelo(...)`:
/// categoria, enunciado, as 4 alternativas e o índice da correta (0 a 3).
class PerguntaModelo {
  final String categoria;
  final String enunciado;
  final List<String> alternativas;
  final int correta;

  const PerguntaModelo(
    this.categoria,
    this.enunciado,
    this.alternativas,
    this.correta,
  );
}

const perguntasIniciais = <PerguntaModelo>[
  // ----- Sinais de trânsito -----
  PerguntaModelo(
    'Sinais de trânsito',
    'Um sinal circular de fundo vermelho com uma barra horizontal branca no centro indica:',
    [
      'Estacionamento proibido',
      'Sentido proibido',
      'Fim de todas as proibições',
      'Via reservada a peões',
    ],
    1,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'Perante um sinal de STOP, o condutor é obrigado a:',
    [
      'Reduzir a velocidade e passar se não vier ninguém',
      'Buzinar e avançar com cuidado',
      'Parar sempre e só avançar quando puder fazê-lo em segurança',
      'Parar apenas se houver outros veículos à vista',
    ],
    2,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'Os sinais de perigo têm, em regra, a forma de:',
    [
      'Triângulo com um vértice para cima e bordo vermelho',
      'Círculo com fundo azul',
      'Quadrado com fundo branco',
      'Octógono vermelho',
    ],
    0,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'Os sinais de obrigação têm, em regra, fundo azul e forma:',
    ['Triangular', 'Quadrada', 'Octogonal', 'Circular'],
    3,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'Um semáforo com a luz amarela intermitente indica:',
    [
      'Paragem obrigatória',
      'Que se deve prosseguir com especial atenção',
      'Via livre, sem qualquer cuidado especial',
      'Proibição de passar',
    ],
    1,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'Os sinais de proibição têm, em regra, forma circular e bordo:',
    ['Vermelho', 'Verde', 'Amarelo', 'Preto'],
    0,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'A luz vermelha de um semáforo indica que o condutor deve:',
    [
      'Abrandar e passar com cuidado',
      'Parar antes da linha de paragem',
      'Acelerar para passar depressa',
      'Buzinar e avançar',
    ],
    1,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'Um sinal de cedência de passagem tem a forma de:',
    [
      'Círculo azul',
      'Quadrado branco',
      'Triângulo com o vértice para baixo',
      'Octógono vermelho',
    ],
    2,
  ),
  PerguntaModelo(
    'Sinais de trânsito',
    'Uma linha contínua no eixo da via significa que:',
    [
      'Se pode ultrapassar sempre',
      'É proibido ultrapassá-la ou pisá-la',
      'É apenas decorativa',
      'Só vale para motociclos',
    ],
    1,
  ),

  // ----- Prioridades e circulação -----
  PerguntaModelo(
    'Prioridades e circulação',
    'Numa rotunda, em regra, tem prioridade:',
    [
      'Quem vai entrar na rotunda',
      'O veículo mais rápido',
      'Quem já está a circular dentro da rotunda',
      'O veículo de maior dimensão',
    ],
    2,
  ),
  PerguntaModelo(
    'Prioridades e circulação',
    'Se um agente de trânsito der uma indicação contrária à do semáforo, deve obedecer:',
    [
      'Ao agente de trânsito',
      'Ao semáforo',
      'A quem estiver à frente',
      'A nenhum dos dois',
    ],
    0,
  ),
  PerguntaModelo(
    'Prioridades e circulação',
    'Ao aproximar-se de um veículo de emergência com sinais sonoros e luminosos ligados, o condutor deve:',
    [
      'Acelerar para sair da frente',
      'Facilitar a passagem, aproximando-se da direita e parando se necessário',
      'Manter a velocidade e a posição',
      'Parar no meio da faixa de rodagem',
    ],
    1,
  ),
  PerguntaModelo(
    'Prioridades e circulação',
    'Quando um peão está a atravessar na passadeira, o condutor deve:',
    [
      'Buzinar para que o peão se apresse',
      'Passar atrás do peão sem reduzir',
      'Parar ou reduzir de modo a deixá-lo passar em segurança',
      'Ultrapassar o veículo da frente',
    ],
    2,
  ),
  PerguntaModelo(
    'Prioridades e circulação',
    'Antes de mudar de direção ou de faixa, o condutor deve:',
    [
      'Travar a fundo',
      'Sinalizar a manobra com antecedência e verificar se é seguro',
      'Mudar rapidamente e só depois sinalizar',
      'Usar apenas a buzina',
    ],
    1,
  ),
  PerguntaModelo(
    'Prioridades e circulação',
    'Em regra, nos cruzamentos sem sinalização, tem prioridade o veículo que:',
    ['Vem da direita', 'Vem da esquerda', 'Vai mais depressa', 'É maior'],
    0,
  ),
  PerguntaModelo(
    'Prioridades e circulação',
    'Ao ultrapassar outro veículo, o condutor deve, em regra, passar:',
    [
      'Pela berma',
      'Pela esquerda, com segurança',
      'Pela direita, sempre',
      'Por onde houver espaço',
    ],
    1,
  ),
  PerguntaModelo(
    'Prioridades e circulação',
    'Ao sair de um parque de estacionamento para a via pública, o condutor deve:',
    [
      'Entrar de imediato, buzinando',
      'Ter sempre prioridade',
      'Ceder a passagem a quem circula na via',
      'Parar no meio da via',
    ],
    2,
  ),

  // ----- Condução e segurança -----
  PerguntaModelo(
    'Condução e segurança',
    'O uso do cinto de segurança deve ser feito:',
    [
      'Só pelo condutor',
      'Só em autoestradas',
      'Só à noite',
      'Por todos os ocupantes do veículo que disponham de cinto',
    ],
    3,
  ),
  PerguntaModelo('Condução e segurança', 'Conduzir com o telemóvel na mão é:', [
    'Perigoso e proibido',
    'Permitido em vias vazias',
    'Permitido só para mensagens curtas',
    'Permitido a baixa velocidade',
  ], 0),
  PerguntaModelo(
    'Condução e segurança',
    'A distância de segurança em relação ao veículo da frente deve ser aumentada quando:',
    [
      'A estrada está seca e vazia',
      'O piso está molhado ou a visibilidade é reduzida',
      'O veículo da frente é pequeno',
      'Se circula de dia',
    ],
    1,
  ),
  PerguntaModelo(
    'Condução e segurança',
    'É perigoso e normalmente proibido ultrapassar:',
    [
      'Numa reta com boa visibilidade e linha descontínua',
      'Um veículo muito lento com a via livre',
      'Em curvas e lombas onde a visibilidade é insuficiente',
      'De dia',
    ],
    2,
  ),
  PerguntaModelo(
    'Condução e segurança',
    'Se sentir sono ou cansaço ao volante, deve:',
    [
      'Ligar o rádio mais alto e continuar',
      'Abrir a janela e aumentar a velocidade',
      'Beber café e continuar sem parar',
      'Parar num local seguro e descansar',
    ],
    3,
  ),
  PerguntaModelo(
    'Condução e segurança',
    'A distância de segurança serve para:',
    [
      'Poupar combustível',
      'Permitir travar a tempo sem colidir com o veículo da frente',
      'Ultrapassar mais facilmente',
      'Evitar o desgaste dos pneus',
    ],
    1,
  ),
  PerguntaModelo(
    'Condução e segurança',
    'Ao cruzar-se à noite com outro veículo, o condutor deve:',
    [
      'Manter os máximos ligados',
      'Desligar todas as luzes',
      'Usar os médios para não ofuscar o outro condutor',
      'Acender os quatro piscas',
    ],
    2,
  ),
  PerguntaModelo(
    'Condução e segurança',
    'O apoio de cabeça do banco serve para:',
    [
      'Dar mais conforto ao condutor',
      'Reduzir o risco de lesões no pescoço em caso de colisão',
      'Guardar objetos',
      'Apoiar as mãos',
    ],
    1,
  ),
  PerguntaModelo(
    'Condução e segurança',
    'Antes de abrir a porta de um veículo estacionado, o condutor deve:',
    [
      'Abrir de imediato',
      'Buzinar',
      'Verificar se vêm outros veículos, peões ou ciclistas',
      'Acender os máximos',
    ],
    2,
  ),

  // ----- Velocidade e travagem -----
  PerguntaModelo(
    'Velocidade e travagem',
    'A distância de paragem corresponde à soma de:',
    [
      'Distância de segurança + distância de ultrapassagem',
      'Distância de reação + distância de travagem',
      'Distância de travagem + distância de visibilidade',
      'Distância de reação + distância de segurança',
    ],
    1,
  ),
  PerguntaModelo(
    'Velocidade e travagem',
    'Se a velocidade do veículo duplicar, a distância de travagem:',
    [
      'Mantém-se igual',
      'Duplica exatamente',
      'Aumenta cerca de quatro vezes',
      'Diminui',
    ],
    2,
  ),
  PerguntaModelo(
    'Velocidade e travagem',
    'Em caso de aquaplanagem, o condutor deve:',
    [
      'Tirar o pé do acelerador e segurar o volante com firmeza, sem travar bruscamente',
      'Travar a fundo',
      'Dar um golpe forte no volante',
      'Acelerar para recuperar aderência',
    ],
    0,
  ),
  PerguntaModelo(
    'Velocidade e travagem',
    'O álcool, mesmo em pequena quantidade, no condutor:',
    [
      'Melhora a concentração',
      'Reduz os reflexos e a perceção do perigo',
      'Não tem efeito se comer bem',
      'Só afeta quem bebe muito',
    ],
    1,
  ),
  PerguntaModelo(
    'Velocidade e travagem',
    'Com nevoeiro cerrado, o condutor deve:',
    [
      'Manter a velocidade e as luzes apagadas',
      'Usar luzes de máximos',
      'Seguir muito junto ao veículo da frente',
      'Reduzir a velocidade e ligar as luzes adequadas',
    ],
    3,
  ),
  PerguntaModelo(
    'Velocidade e travagem',
    'Em piso molhado, a distância de travagem:',
    ['Diminui', 'Mantém-se igual', 'Não depende do piso', 'Aumenta'],
    3,
  ),
  PerguntaModelo(
    'Velocidade e travagem',
    'Numa travagem de emergência, deve evitar-se:',
    [
      'Olhar para a frente',
      'O bloqueio das rodas, que faz perder o controlo da direção',
      'Segurar o volante com firmeza',
      'Pisar o travão',
    ],
    1,
  ),
  PerguntaModelo(
    'Velocidade e travagem',
    'A velocidade adequada é aquela que:',
    [
      'É sempre a máxima permitida',
      'Acompanha o veículo mais rápido',
      'Se adapta à via, ao trânsito e à visibilidade',
      'Impressiona os passageiros',
    ],
    2,
  ),

  // ----- Documentos e legislação -----
  PerguntaModelo(
    'Documentos e legislação',
    'Para conduzir na via pública, o condutor deve ser titular de:',
    [
      'Carta de condução da categoria correspondente ao veículo',
      'Apenas um documento de identificação',
      'Qualquer carta, independentemente da categoria',
      'Autorização verbal do proprietário',
    ],
    0,
  ),
  PerguntaModelo(
    'Documentos e legislação',
    'Numa fiscalização, o condutor deve apresentar:',
    [
      'Apenas o bilhete de identidade',
      'A carta de condução e os documentos do veículo, incluindo o seguro',
      'Apenas o livrete',
      'Nenhum documento se for conhecido do agente',
    ],
    1,
  ),
  PerguntaModelo(
    'Documentos e legislação',
    'O seguro de responsabilidade civil automóvel serve para:',
    [
      'Reparar sempre o próprio veículo',
      'Pagar o combustível',
      'Substituir a carta de condução',
      'Cobrir os danos causados a terceiros num acidente',
    ],
    3,
  ),
  PerguntaModelo('Documentos e legislação', 'A carta de condução deve ser:', [
    'Deixada em casa',
    'Levada pelo condutor quando conduz',
    'Emprestada a quem não a tem',
    'Trocada a cada viagem',
  ], 1),
  PerguntaModelo(
    'Documentos e legislação',
    'Permitir que conduza o seu veículo quem não tem carta de condução:',
    [
      'É permitido em estradas vazias',
      'É permitido se for familiar',
      'É proibido e pode trazer consequências legais',
      'É permitido de dia',
    ],
    2,
  ),
  PerguntaModelo(
    'Documentos e legislação',
    'O seguro obrigatório do veículo deve estar:',
    [
      'Em vigor',
      'Vencido, sem problema',
      'Válido só à noite',
      'Dispensado em viagens curtas',
    ],
    0,
  ),

  // ----- Mecânica e socorro -----
  PerguntaModelo(
    'Mecânica e socorro',
    'Antes de iniciar uma viagem, convém verificar:',
    [
      'Apenas o rádio',
      'Apenas a limpeza do veículo',
      'Níveis, pneus e luzes',
      'Apenas o combustível',
    ],
    2,
  ),
  PerguntaModelo(
    'Mecânica e socorro',
    'A luz vermelha da pressão do óleo acesa no painel durante a marcha indica:',
    [
      'Que o depósito está cheio',
      'Que a pressão do óleo é insuficiente e o motor deve ser parado assim que seja seguro',
      'Que o ar condicionado está ligado',
      'Que é altura de mudar de velocidade',
    ],
    1,
  ),
  PerguntaModelo(
    'Mecânica e socorro',
    'A pressão dos pneus deve ser verificada:',
    [
      'Regularmente e, de preferência, com os pneus frios',
      'Só quando um pneu fica vazio',
      'Apenas uma vez por ano',
      'Com os pneus muito quentes',
    ],
    0,
  ),
  PerguntaModelo(
    'Mecânica e socorro',
    'Num veículo imobilizado por avaria na faixa de rodagem, o triângulo de pré-sinalização deve ser colocado:',
    [
      'Dentro do veículo',
      'Atrás do veículo, a uma distância que permita aos outros condutores vê-lo com antecedência',
      'Ao lado da porta do condutor',
      'À frente do veículo',
    ],
    1,
  ),
  PerguntaModelo(
    'Mecânica e socorro',
    'Perante um acidente com feridos, a primeira atitude deve ser:',
    [
      'Retirar logo os feridos do veículo',
      'Sair do local sem dizer nada',
      'Fotografar a cena antes de tudo',
      'Proteger o local, alertar os serviços de socorro e não mover os feridos sem necessidade',
    ],
    3,
  ),
  PerguntaModelo(
    'Mecânica e socorro',
    'Ao alertar os serviços de emergência após um acidente, deve indicar:',
    [
      'O local exato, o número de vítimas e o seu estado',
      'Apenas o seu nome',
      'Apenas a marca do veículo',
      'Que não precisa de ajuda',
    ],
    0,
  ),
  PerguntaModelo('Mecânica e socorro', 'Pneus com os sulcos muito gastos:', [
    'Melhoram a travagem',
    'Poupam combustível sem riscos',
    'Aumentam o risco de perda de aderência, sobretudo em piso molhado',
    'Não têm qualquer efeito',
  ], 2),
  PerguntaModelo(
    'Mecânica e socorro',
    'O líquido de arrefecimento serve para:',
    [
      'Lavar o para-brisas',
      'Manter o motor a uma temperatura adequada',
      'Lubrificar os pneus',
      'Aumentar a velocidade',
    ],
    1,
  ),
  PerguntaModelo(
    'Mecânica e socorro',
    'A luz de aviso da bateria acesa no painel indica:',
    [
      'Que o combustível acabou',
      'Que os faróis estão ligados',
      'Que o óleo está cheio',
      'Um problema no sistema de carga elétrica',
    ],
    3,
  ),
  PerguntaModelo(
    'Mecânica e socorro',
    'O colete refletor deve ser vestido ao sair do veículo imobilizado na faixa de rodagem para:',
    [
      'Ser mais visível para os outros condutores',
      'Ficar mais quente',
      'Mostrar autoridade',
      'Evitar multas de estacionamento',
    ],
    0,
  ),
];
