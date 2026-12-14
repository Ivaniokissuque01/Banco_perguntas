import 'package:material_ui/material_ui.dart';

import '../providers/banco_provider.dart';

// Tela principal do aplicativo.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.banco});

  final BancoProvider banco;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Banco de Perguntas')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (banco.categorias.isEmpty) return;
          // TEMPORÁRIO: adiciona uma pergunta de teste.
          // Mais tarde isto abre o formulário.
          banco.adicionarPergunta(
            enunciado: 'Qual é a cor do sinal de STOP?',
            alternativas: ['Verde', 'Vermelho', 'Azul', 'Amarelo'],
            indiceCorreta: 1,
            categoriaId: banco.categorias.first.id,
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListenableBuilder(
        listenable: banco,
        builder: (context, _) {
          final lista = banco.perguntasFiltradas;
          if (lista.isEmpty) {
            return const Center(child: Text('Ainda não há perguntas.'));
          }
          return ListView.builder(
            itemCount: lista.length,
            itemBuilder: (context, i) {
              final p = lista[i];
              return ListTile(
                title: Text(p.enunciado),
                subtitle: Text(banco.nomeCategoria(p.categoriaId)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => banco.eliminarPergunta(p.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
