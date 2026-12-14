import 'package:material_ui/material_ui.dart';

import '../models/perguntas.dart';
import '../providers/banco_provider.dart';
import '../widgets/dialogs.dart';

class PerguntasFormScreen extends StatefulWidget {
  const PerguntasFormScreen({super.key, required this.banco, this.pergunta});

  final BancoProvider banco;
  final Pergunta? pergunta;

  @override
  State<PerguntasFormScreen> createState() => _PerguntasFormScreenState();
}

class _PerguntasFormScreenState extends State<PerguntasFormScreen> {
  static const letras = ['A', 'B', 'C', 'D'];

  final formKey = GlobalKey<FormState>();
  final categoriaKey = GlobalKey<FormFieldState<String>>();
  final corretaKey = GlobalKey<FormFieldState<int>>();

  late final TextEditingController enunciado;
  late final List<TextEditingController> alternativas;
  bool aGuardar = false;

  bool get editando => widget.pergunta != null;

  @override
  void initState() {
    super.initState();
    final pergunta = widget.pergunta;
    enunciado = TextEditingController(text: pergunta?.enunciado ?? '');
    alternativas = List.generate(
      4,
      (index) => TextEditingController(
        text: pergunta != null && index < pergunta.alternativas.length
            ? pergunta.alternativas[index]
            : '',
      ),
    );
  }

  @override
  void dispose() {
    enunciado.dispose();
    for (final controller in alternativas) {
      controller.dispose();
    }
    super.dispose();
  }

  String? validarEnunciado(String? valor) {
    final texto = valor?.trim() ?? '';
    if (texto.isEmpty) {
      return 'Escreva o enunciado da pergunta.';
    }
    if (texto.length < 5) {
      return 'O enunciado deve ter pelo menos 5 caracteres.';
    }
    if (texto.length > 300) {
      return 'O enunciado pode ter no máximo 300 caracteres.';
    }
    return null;
  }

  String? validarAlternativa(int indice, String? valor) {
    final texto = valor?.trim().toLowerCase() ?? '';
    if (texto.isEmpty) return 'Preencha a alternativa ${letras[indice]}.';
    if ((valor?.trim().length ?? 0) > 150) {
      return 'A alternativa pode ter no máximo 150 caracteres.';
    }

    for (var i = 0; i < alternativas.length; i++) {
      if (i != indice && alternativas[i].text.trim().toLowerCase() == texto) {
        return 'Alternativas repetidas não são permitidas.';
      }
    }
    return null;
  }

  Future<void> novaCategoria() async {
    final nome = await pedirNomeCategoria(context);
    if (nome == null || !mounted) return;

    final criada = await widget.banco.adicionarCategoria(nome);
    if (!mounted) return;
    if (criada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Já existe uma categoria com esse nome.')),
      );
      return;
    }
    categoriaKey.currentState?.didChange(criada.id);
  }

  Future<void> guardar() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => aGuardar = true);
    final valoresAlternativas = alternativas
        .map((controller) => controller.text.trim())
        .toList();
    final categoriaId = categoriaKey.currentState!.value!;
    final indiceCorreta = corretaKey.currentState!.value!;

    if (editando) {
      await widget.banco.atualizarPergunta(
        widget.pergunta!.copyWith(
          enunciado: enunciado.text.trim(),
          alternativas: valoresAlternativas,
          indiceCorreta: indiceCorreta,
          categoriaId: categoriaId,
        ),
      );
    } else {
      await widget.banco.adicionarPergunta(
        enunciado: enunciado.text.trim(),
        alternativas: valoresAlternativas,
        indiceCorreta: indiceCorreta,
        categoriaId: categoriaId,
      );
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Widget campoCategoria() {
    final cores = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: widget.banco,
      builder: (context, _) {
        return FormField<String>(
          key: categoriaKey,
          initialValue: widget.pergunta?.categoriaId,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (valor) => valor == null ? 'Escolha uma categoria.' : null,
          builder: (estado) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final categoria in widget.banco.categorias)
                      ChoiceChip(
                        label: Text(categoria.nome),
                        selected: estado.value == categoria.id,
                        onSelected: (_) => estado.didChange(categoria.id),
                      ),
                    ActionChip(
                      avatar: const Icon(Icons.add, size: 18),
                      label: const Text('Nova categoria'),
                      onPressed: novaCategoria,
                    ),
                  ],
                ),
                if (estado.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 6, left: 4),
                    child: Text(
                      estado.errorText!,
                      style: TextStyle(color: cores.error, fontSize: 12),
                    ),
                  ),
              ],
            );
          },
        );
      },
    );
  }

  Widget campoAlternativas() {
    final cores = Theme.of(context).colorScheme;
    return FormField<int>(
      key: corretaKey,
      initialValue: widget.pergunta?.indiceCorreta,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (valor) =>
          valor == null ? 'Marque a alternativa correta.' : null,
      builder: (estado) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < 4; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Marcar ${letras[i]} como correta',
                      isSelected: estado.value == i,
                      icon: const Icon(Icons.radio_button_unchecked),
                      selectedIcon: Icon(
                        Icons.check_circle,
                        color: cores.primary,
                      ),
                      onPressed: () => estado.didChange(i),
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: alternativas[i],
                        textCapitalization: TextCapitalization.sentences,
                        decoration: InputDecoration(
                          labelText: 'Alternativa ${letras[i]}',
                          border: const OutlineInputBorder(),
                        ),
                        validator: (valor) => validarAlternativa(i, valor),
                      ),
                    ),
                  ],
                ),
              ),
            if (estado.hasError)
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  estado.errorText!,
                  style: TextStyle(color: cores.error, fontSize: 12),
                ),
              ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(editando ? 'Editar pergunta' : 'Nova pergunta'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Form(
            key: formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextFormField(
                  controller: enunciado,
                  minLines: 2,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Enunciado da pergunta',
                    alignLabelWithHint: true,
                    border: OutlineInputBorder(),
                  ),
                  validator: validarEnunciado,
                ),
                const SizedBox(height: 20),
                Text('Categoria', style: tema.textTheme.titleSmall),
                const SizedBox(height: 8),
                campoCategoria(),
                const SizedBox(height: 20),
                Text('Alternativas', style: tema.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  'Toque no círculo para marcar a alternativa correta.',
                  style: tema.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                campoAlternativas(),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: aGuardar ? null : guardar,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(
                    editando ? 'Guardar alterações' : 'Guardar pergunta',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
