class Pergunta {
  final String id;
  final String enunciado;
  final List<String> alternativas;
  final int indiceCorreta;
  final String categoriaId;

  const Pergunta({
    required this.id,
    required this.enunciado,
    required this.alternativas,
    required this.indiceCorreta,
    required this.categoriaId,
  });
  String get respostaCorreta => alternativas[indiceCorreta];

  Pergunta copyWith({
    String? id,
    String? enunciado,
    List<String>? alternativas,
    int? indiceCorreta,
    String? categoriaId,
  }) {
    return Pergunta(
      id: id ?? this.id,
      enunciado: enunciado ?? this.enunciado,
      alternativas: alternativas ?? this.alternativas,
      indiceCorreta: indiceCorreta ?? this.indiceCorreta,
      categoriaId: categoriaId ?? this.categoriaId,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'enunciado': enunciado,
      'alternativas': alternativas,
      'indiceCorreta': indiceCorreta,
      'categoriaId': categoriaId,
    };
  }

  factory Pergunta.fromMap(Map<String, dynamic> json) {
    return Pergunta(
      id: json['id'] as String? ?? '',
      enunciado: json['enunciado'] as String? ?? '',
      alternativas: List<String>.from(
        json['alternativas'] as List<dynamic>? ?? [],
      ),
      indiceCorreta: json['indiceCorreta'] as int? ?? 0,
      categoriaId: json['categoriaId'] as String? ?? '',
    );
  }
}
