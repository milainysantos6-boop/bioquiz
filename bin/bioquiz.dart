// BioQuiz - Quiz de perguntas e respostas sobre Biologia.
import 'dart:io';

void main() {
  int pontuacao = 0;

  List<Map<String, dynamic>> perguntas = [
    {
      'pergunta': 'Qual é a unidade básica da vida?',
      'alternativas': [
        'A) Átomo',
        'B) Célula',
        'C) Tecido',
        'D) Órgão'
      ],
      'correta': 'B',
    },
    {
      'pergunta': 'Qual organela produz energia para a célula?',
      'alternativas': [
        'A) Núcleo',
        'B) Ribossomo',
        'C) Mitocôndria',
        'D) Lisossomo'
      ],
      'correta': 'C',
    },
    {
      'pergunta': 'Qual molécula armazena as informações genéticas?',
      'alternativas': [
        'A) DNA',
        'B) Água',
        'C) Glicose',
        'D) Proteína'
      ],
      'correta': 'A',
    },
    {
      'pergunta': 'Qual parte da planta absorve água e sais minerais?',
      'alternativas': [
        'A) Flor',
        'B) Folha',
        'C) Caule',
        'D) Raiz'
      ],
      'correta': 'D',
    },
    {
      'pergunta': 'Como as plantas produzem seu próprio alimento?',
      'alternativas': [
        'A) Respiração',
        'B) Fotossíntese',
        'C) Digestão',
        'D) Fermentação'
      ],
      'correta': 'B',
    },
  ];

  print('====================================');
  print('          BEM-VINDO AO BIOQUIZ!');
  print('       Teste seus conhecimentos!');
  print('====================================');

  stdout.write('\nDigite seu nome: ');
  String nome = stdin.readLineSync() ?? '';

  while (nome.trim().isEmpty) {
    print('Por favor, digite seu nome.');
    stdout.write('Digite seu nome: ');
    nome = stdin.readLineSync() ?? '';
  }

  print('\nOlá, $nome! Vamos começar!');

  for (int i = 0; i < perguntas.length; i++) {
    print('\n--------------------------------');
    print('Pergunta ${i + 1} de ${perguntas.length}');
    print(perguntas[i]['pergunta']);

    for (String alternativa in perguntas[i]['alternativas']) {
      print(alternativa);
    }

    String resposta = '';

    while (!['A', 'B', 'C', 'D'].contains(resposta)) {
      stdout.write('\nSua resposta: ');
      resposta = (stdin.readLineSync() ?? '').trim().toUpperCase();

      if (!['A', 'B', 'C', 'D'].contains(resposta)) {
        print('Resposta inválida! Digite A, B, C ou D.');
      }
    }

    if (resposta == perguntas[i]['correta']) {
      print('Parabéns! Você acertou!');
      pontuacao++;
    } else {
      print('Que pena! Você errou.');
      print('A resposta correta era: ${perguntas[i]['correta']}');
    }
  }

  print('\n====================================');
  print('             RESULTADO FINAL');
  print('====================================');
  print('Jogador: $nome');
  print('Pontuação: $pontuacao de ${perguntas.length} perguntas.');

  if (pontuacao == 5) {
    print('Excelente! Você é um mestre da Biologia!');
  } else if (pontuacao >= 3) {
    print('Muito bem! Você conhece bastante Biologia!');
  } else {
    print('Continue estudando! Você pode melhorar!');
  }

  print('====================================');
  print('       Obrigado por jogar BIOQUIZ!');
  print('====================================');
}
