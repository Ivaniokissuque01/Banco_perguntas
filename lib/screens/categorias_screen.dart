import 'package:material_ui/material_ui.dart';

import '../providers/banco_provider.dart';
import '../widgets/dialogs.dart';

class CategoriasScreen extends StatelessWidget {
  const CategoriasScreen({super.key, required this.banco});

  final BancoProvider banco;

  void _aviso(BuildContext context, String mensagem) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensagem)));
  }

  Future<void> _criar(BuildContext context) async {
    final nome = await pedirNomeCategoria(context);
    if (nome == null || !context.mounted) return;

    final criada = await banco.adicionarCategoria(nome);
    if (!context.mounted) return;
    if (criada == null) {
      _aviso(context, 'Já existe uma categoria com esse nome.');
    }
  }

  Future<void> _eliminar(BuildContext context, String id, String nome) async {
    if (banco.totalPerguntasDacategoria(id) > 0) {
      _aviso(
        context,
        'Não é possível eliminar "$nome": existem perguntas associadas.',
      );
      return;
    }

    final confirmacao = await confirmar(
      context,
      titulo: 'Eliminar categoria',
      mensagem: 'Eliminar a categoria "$nome"?',
    );
    if (confirmacao != true || !context.mounted) return;

    await banco.eliminarCategoria(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categorias')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _criar(context),
        icon: const Icon(Icons.add),
        label: const Text('Nova categoria'),
      ),
      body: ListenableBuilder(
        listenable: banco,
        builder: (context, _) {
          final categorias = banco.categorias;
          if (categorias.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Text(
                  'Ainda não há categorias.\nCrie a primeira para organizar as perguntas.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                itemCount: categorias.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final categoria = categorias[index];
                  final total = banco.totalPerguntasDacategoria(categoria.id);
                  return ListTile(
                    leading: const Icon(Icons.folder_outlined),
                    title: Text(categoria.nome),
                    subtitle: Text('$total pergunta(s)'),
                    trailing: IconButton(
                      tooltip: 'Eliminar',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () =>
                          _eliminar(context, categoria.id, categoria.nome),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
