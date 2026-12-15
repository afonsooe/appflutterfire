// ignore_for_file: deprecated_member_use
// lib/teste_servico.dart
// Ponto de entrada provisório para demonstrar o DatabaseService (Marco 2.2).
// Execução: flutter run -d chrome -t lib/teste_servico.dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'models/aluno.dart';
import 'services/database_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TesteServicoApp());
}

class TesteServicoApp extends StatelessWidget {
  const TesteServicoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TesteServicoTela(),
    );
  }
}

class TesteServicoTela extends StatefulWidget {
  const TesteServicoTela({super.key});

  @override
  State<TesteServicoTela> createState() => _TesteServicoTelaState();
}

class _TesteServicoTelaState extends State<TesteServicoTela> {
  final List<String> _log = [];

  @override
  void initState() {
    super.initState();
    _executar();
  }

  void _registrar(String msg) {
    debugPrint(msg);
    if (!mounted) return;
    setState(() => _log.add(msg));
  }

    // Na Web o erro de duplicidade chega embrulhado em Exception; reconhece pelo texto.
  bool _ehDuplicidade(Object e) =>
      e.toString().contains('Já existe um aluno com essa matrícula');

  Future<void> _executar() async {
    final servico = DatabaseService();
    final aluno = Aluno(
      nome: 'Maria',
      id: 1234,
      anoLetivo: DateTime.now().year,
      nota1: 8.0,
      nota2: 6.0,
    );
    _registrar('1) Objeto Aluno criado: ${aluno.nome}, matrícula ${aluno.id}');

    try {
      await servico.salvarAluno(aluno);
      _registrar('2) salvarAluno(): aluno gravado no Firestore');
    } catch (e) {
      if (_ehDuplicidade(e)) {
        _registrar('2) salvarAluno(): matrícula 1234 já existia (gravada em execução anterior)');
      } else {
        _registrar('2) ERRO ao gravar: $e');
        return;
      }
    }

    try {
      final lista = await servico.listarAlunos();
      _registrar('3) listarAlunos(): ${lista.length} registro(s) retornado(s)');
      final encontrado = lista.any((a) => a.id == 1234);
      _registrar('4) Maria (1234) aparece na lista: ${encontrado ? "SIM" : "NÃO"}');
    } catch (e) {
      _registrar('3) ERRO ao listar: $e');
      return;
    }

    try {
      await servico.salvarAluno(aluno);
      _registrar('5) ERRO: a matrícula duplicada foi aceita!');
    } catch (e) {
      _registrar(_ehDuplicidade(e)
          ? '5) Duplicidade impedida: Já existe um aluno com essa matrícula.'
          : '5) ERRO inesperado: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teste do DatabaseService (Marco 2.2)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _log
            .map((l) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(l, style: const TextStyle(fontSize: 16)),
                ))
            .toList(),
      ),
    );
  }
}