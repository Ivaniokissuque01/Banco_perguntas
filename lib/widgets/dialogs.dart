import 'package:material_ui/material_ui.dart';

Future<bool?> confirmar(
  BuildContext context, {
  required String titulo,
  required String mensagem,
}) {
  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(titulo),
      content: Text(mensagem),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Eliminar'),
        ),
      ],
    ),
  );
}

Future<String?> pedirNomeCategoria(BuildContext context) {
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Nova categoria'),
      content: TextField(
        controller: controller,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(
          labelText: 'Nome da categoria',
          border: OutlineInputBorder(),
        ),
        onSubmitted: (value) {
          final nome = value.trim();
          Navigator.pop(dialogContext, nome.isEmpty ? null : nome);
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            final nome = controller.text.trim();
            Navigator.pop(dialogContext, nome.isEmpty ? null : nome);
          },
          child: const Text('Criar'),
        ),
      ],
    ),
  ).whenComplete(controller.dispose);
}
