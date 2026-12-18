import 'package:material_ui/material_ui.dart';

import '../models/perguntas.dart';
import '../providers/banco_provider.dart';
import '../widgets/dialogs.dart';
import '../widgets/pergunta_card.dart';
import 'categorias_screen.dart';
import 'perguntas_form_screen.dart';
import 'quiz_screen.dart';
import '../widgets/gerar_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.banco});

  final BancoProvider banco;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _termoController = TextEditingController();

  @override
  void dispose() {
    _termoController.dispose();
    super.dispose();
  }

  Future<void> _abrirFormulario([Pergunta? pergunta]) async {
    if (widget.banco.categorias.isEmpty) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoriasScreen(banco: widget.banco),
        ),
      );
      if (!mounted || widget.banco.categorias.isEmpty) return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PerguntasFormScreen(banco: widget.banco, pergunta: pergunta),
      ),
    );
  }

  Future<void> _eliminarPergunta(
    BuildContext context,
    Pergunta pergunta,
  ) async {
    final confirmarEliminar = await confirmar(
      context,
      titulo: 'Eliminar pergunta',
      mensagem: 'Eliminar esta pergunta?',
    );
    if (confirmarEliminar == true) {
      await widget.banco.eliminarPergunta(pergunta.id);
    }
  }

  Future<void> _gerarAleatorias() async {
    final escolha = await escolherGerar(context, widget.banco);
    if (escolha == null) return;

    final adicionadas = await widget.banco.gerarPerguntasAleatorias(
      escolha.quantidade,
      categoria: escolha.categoria,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$adicionadas pergunta(s) aleatória(s) adicionada(s).'),
        ),
      );
  }

  void _abrirCategorias() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CategoriasScreen(banco: widget.banco)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banco de Perguntas'),
        actions: [
          IconButton(
            tooltip: 'Categorias',
            icon: const Icon(Icons.folder_outlined),
            onPressed: _abrirCategorias,
          ),
          IconButton(
            tooltip: 'Gerar perguntas aleatórias',
            icon: const Icon(Icons.casino_outlined),
            onPressed: _gerarAleatorias,
          ),
          IconButton(
            tooltip: 'Responder perguntas',
            icon: const Icon(Icons.quiz_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => QuizScreen(banco: widget.banco),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Nova pergunta'),
      ),
      body: ListenableBuilder(
        listenable: widget.banco,
        builder: (context, _) {
          final perguntas = widget.banco.perguntasFiltradas;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: TextField(
                      controller: _termoController,
                      onChanged: widget.banco.definirTermo,
                      decoration: InputDecoration(
                        hintText: 'Pesquisar perguntas ou alternativas',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _termoController.text.isEmpty
                            ? null
                            : IconButton(
                                tooltip: 'Limpar pesquisa',
                                onPressed: () {
                                  _termoController.clear();
                                  widget.banco.definirTermo('');
                                },
                                icon: const Icon(Icons.clear),
                              ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: DropdownMenu<String>(
                        width: 260,
                        label: const Text('Categoria'),
                        initialSelection:
                            widget.banco.filtroCategoriaId?.isEmpty == true
                            ? null
                            : widget.banco.filtroCategoriaId,
                        dropdownMenuEntries: [
                          const DropdownMenuEntry<String>(
                            value: '',
                            label: 'Todas as categorias',
                          ),
                          for (final categoria in widget.banco.categorias)
                            DropdownMenuEntry<String>(
                              value: categoria.id,
                              label: categoria.nome,
                            ),
                        ],
                        onSelected: (valor) {
                          widget.banco.definirFiltroCategoria(valor);
                        },
                      ),
                    ),
                  ),
                  Expanded(
                    child: perguntas.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Text(
                                widget.banco.perguntas.isEmpty
                                    ? 'Ainda não há perguntas.'
                                    : 'Nenhuma pergunta corresponde ao filtro.',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                            itemCount: perguntas.length,
                            itemBuilder: (context, index) {
                              final pergunta = perguntas[index];
                              return PerguntaCard(
                                pergunta: pergunta,
                                nomeCategoria: widget.banco.nomeCategoria(
                                  pergunta.categoriaId,
                                ),
                                onEditar: () => _abrirFormulario(pergunta),
                                onEliminar: () =>
                                    _eliminarPergunta(context, pergunta),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
