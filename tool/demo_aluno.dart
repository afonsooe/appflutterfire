// tool/demo_aluno.dart
// Demonstração do Marco 2.1: classe Aluno (POO).
import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  final anoAtual = DateTime.now().year;

  // 1) Criação do objeto
  final aluno = Aluno(
    nome: 'Maria',
    id: 1234,
    anoLetivo: anoAtual,
    nota1: 8.0,
    nota2: 6.0,
  );
  print('1) Objeto criado: ${aluno.nome}, matrícula ${aluno.id}, ano ${aluno.ano}');

  // 2) Média (esperado: 7.0)
  print('2) Média: ${aluno.media}');

  // 3) Conversão para Map
  final mapa = aluno.toMap();
  print('3) toMap(): $mapa');

  // 4) Reconstrução a partir do Map
  final reconstruido = Aluno.fromMap(mapa);
  print('4) fromMap(): ${reconstruido.nome}, matrícula ${reconstruido.id}, '
      'ano ${reconstruido.ano}, média ${reconstruido.media}');

  // 5) Matrícula inválida
  try {
    Aluno(nome: 'Ana', id: -1, anoLetivo: anoAtual);
  } on ArgumentError catch (e) {
    print('5) Matrícula inválida rejeitada: ${e.message}');
  }

  // 6) Ano letivo fora do intervalo
  try {
    Aluno(nome: 'Ana', id: 2, anoLetivo: 2010);
  } on ArgumentError catch (e) {
    print('6) Ano letivo inválido rejeitado: ${e.message}');
  }
}