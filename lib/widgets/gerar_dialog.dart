import 'package:material_ui/material_ui.dart';

import '../data/perguntas_iniciais.dart';
import '../providers/banco_provider.dart';

/// Escolha feita no diálogo: categoria (null = todas) e quantidade.
typedef EscolhaGerar = ({String? categoria, int quantidade});

/// Pergunta ao utilizador quantas perguntas aleatórias quer gerar e de
/// que categoria. Devolve `null` se cancelar.
Future<EscolhaGerar?> escolherGerar(BuildContext context, BancoProvider banco) {
  return showDialog<EscolhaGerar>(
    context: context,
    builder: (_) => _GerarDialog(banco: banco),
  );
}

class _GerarDialog extends StatefulWidget {
  const _GerarDialog({required this.banco});

  final BancoProvider banco;

  @override
  State<_GerarDialog> createState() => _GerarDialogState();
}

class _GerarDialogState extends State<_GerarDialog> {
  static const _quantidades = [5, 10, 15];

  String? _categoria; // null = todas
  int _quantidade = 5;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final categorias = perguntasIniciais
        .map((m) => m.categoria)
        .toSet()
        .toList();
    final disponiveis = widget.banco.exemplosDisponiveis(categoria: _categoria);
    final serao = _quantidade < disponiveis ? _quantidade : disponiveis;

    return AlertDialog(
      title: const Text('Gerar perguntas aleatórias'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Categoria', style: tema.textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                ChoiceChip(
                  label: const Text('Todas'),
                  selected: _categoria == null,
                  onSelected: (_) => setState(() => _categoria = null),
                ),
                for (final c in categorias)
                  ChoiceChip(
                    label: Text(c),
                    selected: _categoria == c,
                    onSelected: (_) => setState(() => _categoria = c),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Quantidade', style: tema.textTheme.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: [
                for (final n in _quantidades)
                  ButtonSegment<int>(value: n, label: Text('$n')),
              ],
              selected: {_quantidade},
              onSelectionChanged: (v) => setState(() => _quantidade = v.first),
            ),
            const SizedBox(height: 16),
            Text(
              disponiveis == 0
                  ? 'Já tem todas as perguntas de exemplo desta categoria.'
                  : 'Ainda por adicionar: $disponiveis. '
                        'Serão adicionadas $serao.',
              style: tema.textTheme.bodySmall,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: disponiveis == 0
              ? null
              : () => Navigator.pop(context, (
                  categoria: _categoria,
                  quantidade: _quantidade,
                )),
          child: const Text('Gerar'),
        ),
      ],
    );
  }
}
