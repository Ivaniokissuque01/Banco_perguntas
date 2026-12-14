import 'package:material_ui/material_ui.dart';

import '../models/perguntas.dart';

/// Cartão expansível que mostra uma pergunta, as 4 alternativas
/// (a correta destacada) e os botões de editar / eliminar.
class PerguntaCard extends StatelessWidget {
  const PerguntaCard({
    super.key,
    required this.pergunta,
    required this.nomeCategoria,
    required this.onEditar,
    required this.onEliminar,
  });

  final Pergunta pergunta;
  final String nomeCategoria;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  static const _letras = ['A', 'B', 'C', 'D'];

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(
          pergunta.enunciado,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Chip(
              avatar: const Icon(Icons.folder_outlined, size: 16),
              label: Text(nomeCategoria),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
            ),
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        children: [
          for (var i = 0; i < pergunta.alternativas.length; i++)
            _Alternativa(
              letra: _letras[i],
              texto: pergunta.alternativas[i],
              correta: i == pergunta.indiceCorreta,
              corDestaque: cores.primaryContainer,
              corTextoDestaque: cores.onPrimaryContainer,
            ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                onPressed: onEditar,
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Editar'),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: onEliminar,
                style: TextButton.styleFrom(foregroundColor: cores.error),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Eliminar'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Alternativa extends StatelessWidget {
  const _Alternativa({
    required this.letra,
    required this.texto,
    required this.correta,
    required this.corDestaque,
    required this.corTextoDestaque,
  });

  final String letra;
  final String texto;
  final bool correta;
  final Color corDestaque;
  final Color corTextoDestaque;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: correta ? corDestaque : null,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: correta
              ? corTextoDestaque
              : Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          Text(
            '$letra)',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: correta ? corTextoDestaque : null,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              texto,
              style: TextStyle(color: correta ? corTextoDestaque : null),
            ),
          ),
          if (correta)
            Icon(Icons.check_circle, color: corTextoDestaque, size: 20),
        ],
      ),
    );
  }
}
