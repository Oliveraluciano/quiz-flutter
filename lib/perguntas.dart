import 'package:flutter/material.dart';
import 'perguntas_dados.dart';

class Perguntas extends StatefulWidget {
  const Perguntas({super.key});

  @override
  State<Perguntas> createState() => _PerguntasState();
}

class _PerguntasState extends State<Perguntas> {
  late List<Map<String, dynamic>> perguntasSelecionadas;

  @override
  void initState() {
    super.initState();
    // Embaralhar e selecionar 10 perguntas aleatórias
    perguntasSelecionadas = List.from(perguntas)..shuffle();
    perguntasSelecionadas = perguntasSelecionadas.take(10).toList();
  }

  int perguntaAtual = 0;
  int pontuacao = 0;

  void responder(String respostaSelecionada) {
    final respostaCorreta = perguntasSelecionadas[perguntaAtual]['resposta_correta'] as String;

    if (respostaSelecionada == respostaCorreta) {
      pontuacao += 1;
    }

    if (perguntaAtual < perguntasSelecionadas.length - 1) {
      setState(() {
        perguntaAtual += 1;
      });
      return;
    }

    Navigator.pushNamed(
      context,
      '/resultados',
      arguments: {
        'pontuacao': pontuacao,
        'total': perguntasSelecionadas.length,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = perguntasSelecionadas[perguntaAtual];
    final respostas = currentQuestion['respostas'] as List<String>;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perguntas', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Text(
                'Pergunta ${perguntaAtual + 1} de ${perguntasSelecionadas.length}',
                style: const TextStyle(fontSize: 20),
              ),
            ),
            Text(
              currentQuestion['pergunta'] as String,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ...respostas.map((resposta) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  onPressed: () => responder(resposta),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                    minimumSize: const Size.fromHeight(56),
                  ),
                  child: Text(
                    resposta,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
