import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../models/perguntas.dart';
import '../providers/banco_provider.dart';

enum _Fase { config, jogo, resultado }

/// Ecrã onde o utilizador RESPONDE às perguntas do banco.
/// Três fases: escolher (categoria/quantidade) -> responder -> resultado.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.banco});

  final BancoProvider banco;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  BancoProvider get banco => widget.banco;

  _Fase _fase = _Fase.config;

  // Configuração
  String? _categoriaId; // null = todas
  int _quantidade = 10; // 0 = todas

  // Jogo
  List<Pergunta> _questoes = [];
  int _atual = 0;
  int? _escolhida; // índice ORIGINAL da alternativa escolhida
  List<int> _ordem = [0, 1, 2, 3]; // ordem de apresentação das alternativas
  final List<({Pergunta pergunta, int escolhida})> _respostas = [];

  List<Pergunta> get _pool => banco.perguntas
      .where((p) => _categoriaId == null || p.categoriaId == _categoriaId)
      .toList();

  int get _acertos =>
      _respostas.where((r) => r.escolhida == r.pergunta.indiceCorreta).length;

  void _iniciar() {
    final pool = _pool..shuffle(Random());
    final n = (_quantidade == 0 || _quantidade > pool.length)
        ? pool.length
        : _quantidade;
    setState(() {
      _questoes = pool.take(n).toList();
      _atual = 0;
      _escolhida = null;
      _respostas.clear();
      _ordem = [0, 1, 2, 3]..shuffle(Random());
      _fase = _Fase.jogo;
    });
  }

  void _escolher(int indiceOriginal) {
    if (_escolhida != null) return; // já respondeu
    setState(() {
      _escolhida = indiceOriginal;
      _respostas.add((pergunta: _questoes[_atual], escolhida: indiceOriginal));
    });
  }

  void _seguinte() {
    if (_atual + 1 >= _questoes.length) {
      setState(() => _fase = _Fase.resultado);
      return;
    }
    setState(() {
      _atual++;
      _escolhida = null;
      _ordem = [0, 1, 2, 3]..shuffle(Random());
    });
  }

  void _voltarAoInicio() => setState(() => _fase = _Fase.config);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responder perguntas')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: switch (_fase) {
              _Fase.config => _buildConfig(context),
              _Fase.jogo => _buildJogo(context),
              _Fase.resultado => _buildResultado(context),
            },
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------- CONFIG

  Widget _buildConfig(BuildContext context) {
    final disponiveis = _pool.length;
    final tema = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Escolha a categoria', style: tema.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Todas'),
              selected: _categoriaId == null,
              onSelected: (_) => setState(() => _categoriaId = null),
            ),
            for (final c in banco.categorias)
              ChoiceChip(
                label: Text(c.nome),
                selected: _categoriaId == c.id,
                onSelected: (_) => setState(() => _categoriaId = c.id),
              ),
          ],
        ),
        const SizedBox(height: 24),
        Text('Quantas perguntas?', style: tema.textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 5, label: Text('5')),
            ButtonSegment(value: 10, label: Text('10')),
            ButtonSegment(value: 20, label: Text('20')),
            ButtonSegment(value: 0, label: Text('Todas')),
          ],
          selected: {_quantidade},
          onSelectionChanged: (s) => setState(() => _quantidade = s.first),
        ),
        const SizedBox(height: 16),
        Text(
          disponiveis == 0
              ? 'Não há perguntas nesta categoria.'
              : 'Disponíveis nesta seleção: $disponiveis',
          style: tema.textTheme.bodyMedium,
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: disponiveis == 0 ? null : _iniciar,
          icon: const Icon(Icons.play_arrow),
          label: const Text('Começar'),
        ),
      ],
    );
  }

  // ------------------------------------------------------------------ JOGO

  Widget _buildJogo(BuildContext context) {
    final tema = Theme.of(context);
    final p = _questoes[_atual];
    final respondeu = _escolhida != null;
    final acertou = _escolhida == p.indiceCorreta;
    final ultima = _atual + 1 >= _questoes.length;

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_atual + (respondeu ? 1 : 0)) / _questoes.length,
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Pergunta ${_atual + 1} de ${_questoes.length}  •  '
                '${banco.nomeCategoria(p.categoriaId)}',
                style: tema.textTheme.labelLarge,
              ),
              const SizedBox(height: 12),
              Text(p.enunciado, style: tema.textTheme.titleLarge),
              const SizedBox(height: 16),
              for (var pos = 0; pos < _ordem.length; pos++)
                _opcao(context, p, pos, _ordem[pos]),
              if (respondeu) ...[
                const SizedBox(height: 8),
                Text(
                  acertou
                      ? 'Correto!'
                      : 'Errado. Resposta certa: ${p.respostaCorreta}',
                  style: tema.textTheme.titleMedium?.copyWith(
                    color: acertou
                        ? Colors.green.shade700
                        : Colors.red.shade700,
                  ),
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: respondeu ? _seguinte : null,
              child: Text(ultima ? 'Ver resultado' : 'Seguinte'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _opcao(BuildContext context, Pergunta p, int pos, int indice) {
    final respondeu = _escolhida != null;
    Color? cor;
    IconData? icone;

    if (respondeu) {
      if (indice == p.indiceCorreta) {
        cor = Colors.green.shade100;
        icone = Icons.check_circle;
      } else if (indice == _escolhida) {
        cor = Colors.red.shade100;
        icone = Icons.cancel;
      }
    }

    return Card(
      color: cor,
      child: ListTile(
        leading: CircleAvatar(
          radius: 16,
          child: Text(String.fromCharCode(65 + pos)), // A, B, C, D
        ),
        title: Text(p.alternativas[indice]),
        trailing: icone == null ? null : Icon(icone),
        onTap: respondeu ? null : () => _escolher(indice),
      ),
    );
  }

  // ------------------------------------------------------------- RESULTADO

  Widget _buildResultado(BuildContext context) {
    final tema = Theme.of(context);
    final total = _questoes.length;
    final percentagem = total == 0 ? 0 : (_acertos * 100 / total).round();
    final erradas = _respostas
        .where((r) => r.escolhida != r.pergunta.indiceCorreta)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Icon(
          percentagem >= 70 ? Icons.emoji_events : Icons.menu_book,
          size: 64,
          color: percentagem >= 70 ? Colors.amber.shade700 : null,
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            '$_acertos de $total certas',
            style: tema.textTheme.headlineMedium,
          ),
        ),
        Center(child: Text('$percentagem%', style: tema.textTheme.titleLarge)),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _voltarAoInicio,
                child: const Text('Mudar seleção'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: _iniciar,
                child: const Text('Repetir'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (erradas.isEmpty)
          Text('Sem erros. Excelente!', style: tema.textTheme.titleMedium)
        else ...[
          Text(
            'Para rever (${erradas.length})',
            style: tema.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          for (final r in erradas)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.pergunta.enunciado,
                      style: tema.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A sua resposta: ${r.pergunta.alternativas[r.escolhida]}',
                      style: TextStyle(color: Colors.red.shade700),
                    ),
                    Text(
                      'Correta: ${r.pergunta.respostaCorreta}',
                      style: TextStyle(color: Colors.green.shade700),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }
}
