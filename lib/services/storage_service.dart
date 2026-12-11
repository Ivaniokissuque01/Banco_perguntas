import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/categoria.dart';
import '../models/perguntas.dart';

class StorageService {
  static const _chavePerguntas = 'banco_perguntas';
  static const _chaveCategorias = 'banco_categorias';
  Future<List<Categoria>?> lerCategorias() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString(_chaveCategorias);
    if (texto == null) return null;
    final lista = jsonDecode(texto) as List;
    return lista
        .map((e) => Categoria.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<Pergunta>?> lerPerguntas() async {
    final prefs = await SharedPreferences.getInstance();
    final texto = prefs.getString(_chavePerguntas);
    if (texto == null) return [];
    final lista = jsonDecode(texto) as List;
    return lista
        .map((e) => Pergunta.fromMap(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> salvarCategorias(List<Categoria> categorias) async {
    final prefs = await SharedPreferences.getInstance();
    final lista = categorias.map((e) => e.toMap()).toList();
    final texto = jsonEncode(lista);
    await prefs.setString(_chaveCategorias, texto);
  }

  Future<void> salvarPerguntas(List<Pergunta> perguntas) async {
    final prefs = await SharedPreferences.getInstance();
    final lista = perguntas.map((e) => e.toMap()).toList();
    final texto = jsonEncode(lista);
    await prefs.setString(_chavePerguntas, texto);
  }
}
