import 'package:flutter/foundation.dart';

import '../models/categoria.dart';
import '../models/perguntas.dart';
import '../services/storage_service.dart';

import 'dart:math';

import '../data/perguntas_iniciais.dart';

class BancoProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService();
  List<Categoria> _categorias = [];
  List<Pergunta> _perguntas = [];
  int _contadorIds = 0;
  String? _filtroCategoriaId = "";
  String? _termo = "";

  List<Categoria> get categorias => _categorias;
  List<Pergunta> get perguntas => _perguntas;
  String? get filtroCategoriaId => _filtroCategoriaId;

  //------Carregar perguntas filtradas por categoria e termo de pesquisa---------

  Future<void> carregar() async {
    final guardar = await _storageService.lerCategorias();
    if (guardar == null) {
      _categorias = [Categoria(id: _novoId(), nome: "Geral")];
      await _storageService.salvarCategorias(_categorias);
    } else {
      _categorias = guardar;
    }
    _perguntas = (await _storageService.lerPerguntas()) ?? [];
    notifyListeners();
  }

  //------Consultar e filtrar perguntas---------

  List<Pergunta> get perguntasFiltradas {
    final t = _termo?.trim().toLowerCase() ?? "";
    return _perguntas
        .where((p) {
          final okcategoria =
              _filtroCategoriaId == null ||
              _filtroCategoriaId!.isEmpty ||
              p.categoriaId == _filtroCategoriaId;
          final oktermo =
              t.isEmpty ||
              p.enunciado.toLowerCase().contains(t) ||
              p.alternativas.any((a) => a.toLowerCase().contains(t));
          return okcategoria && oktermo;
        })
        .toList()
        .reversed
        .toList();
  }

  String nomeCategoria(String id) {
    for (final c in _categorias) {
      if (c.id == id) return c.nome;
    }
    return "Categoria não encontrada";
  }

  int totalPerguntasDacategoria(String termo) {
    return _perguntas.where((p) => p.categoriaId == termo).length;
  }

  void definirFiltroCategoria(String? categoriaId) {
    _filtroCategoriaId = categoriaId;
    notifyListeners();
  }

  void definirTermo(String termo) {
    _termo = termo;
    notifyListeners();
  }

  //------CRUD  de perguntas -------------

  Future<void> adicionarPergunta({
    required String enunciado,
    required List<String> alternativas,
    required int indiceCorreta,
    required String categoriaId,
  }) async {
    _perguntas.add(
      Pergunta(
        id: _novoId(),
        enunciado: enunciado,
        alternativas: alternativas,
        indiceCorreta: indiceCorreta,
        categoriaId: categoriaId,
      ),
    );
    await _storageService.salvarPerguntas(_perguntas);
    notifyListeners();
  }

  Future<void> atualizarPergunta(Pergunta pergunta) async {
    final i = _perguntas.indexWhere((p) => p.id == pergunta.id);
    if (i != -1) {
      _perguntas[i] = pergunta;
      await _storageService.salvarPerguntas(_perguntas);
      notifyListeners();
    }
  }

  Future<void> eliminarPergunta(String id) async {
    _perguntas.removeWhere((p) => p.id == id);
    await _storageService.salvarPerguntas(_perguntas);
    notifyListeners();
  }
  //------CRUD  de categorias -------------

  Future<Categoria?> adicionarCategoria(String nome) async {
    final limpo = nome.trim();
    if (_nomeJaExiste(limpo)) {
      return null;
    }
    final novo = Categoria(id: _novoId(), nome: limpo);
    _categorias.add(novo);
    await _storageService.salvarCategorias(_categorias);
    notifyListeners();
    return novo;
  }

  Future<bool> eliminarCategoria(String id) async {
    final i = _categorias.indexWhere((c) => c.id == id);
    if (i == -1) return false;
    _categorias.removeAt(i);
    await _storageService.salvarCategorias(_categorias);
    notifyListeners();
    return true;
  }

  int exemplosDisponiveis({String? categoria}) {
    final jaExistem = _perguntas.map((p) => p.enunciado).toSet();
    return perguntasIniciais
        .where((m) => !jaExistem.contains(m.enunciado))
        .where((m) => categoria == null || m.categoria == categoria)
        .length;
  }

  Future<int> gerarPerguntasAleatorias(
    int quantidade, {
    String? categoria,
  }) async {
    final jaExistem = _perguntas.map((p) => p.enunciado).toSet();
    final disponiveis =
        perguntasIniciais
            .where((m) => !jaExistem.contains(m.enunciado))
            .where((m) => categoria == null || m.categoria == categoria)
            .toList()
          ..shuffle(Random());
    final escolhidas = disponiveis.take(quantidade).toList();

    for (final m in escolhidas) {
      var cat = _categorias
          .where((c) => c.nome.toLowerCase() == m.categoria.toLowerCase())
          .firstOrNull;
      if (cat == null) {
        cat = Categoria(id: _novoId(), nome: m.categoria);
        _categorias.add(cat);
      }
      // Baralha as alternativas para a correta não ficar sempre no mesmo sítio.
      final certa = m.alternativas[m.correta];
      final alternativas = [...m.alternativas]..shuffle(Random());
      _perguntas.add(
        Pergunta(
          id: _novoId(),
          enunciado: m.enunciado,
          alternativas: alternativas,
          indiceCorreta: alternativas.indexOf(certa),
          categoriaId: cat.id,
        ),
      );
    }

    await _storageService.salvarCategorias(_categorias);
    await _storageService.salvarPerguntas(_perguntas);
    notifyListeners();
    return escolhidas.length;
  }

  //------Funções auxiliares -------------

  bool _nomeJaExiste(String nome) {
    final alvo = nome.toLowerCase();
    return _categorias.any((c) => c.nome.toLowerCase() == alvo);
  }

  String _novoId() {
    return '${DateTime.now().microsecondsSinceEpoch}_${_contadorIds++}';
  }
}
