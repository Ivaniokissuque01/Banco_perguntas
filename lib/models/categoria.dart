class Categoria {
  final String id;
  final String nome;

  const Categoria({required this.id, required this.nome});
  Map<String, dynamic> toMap() {
    return {'id': id, 'nome': nome};
  }

  factory Categoria.fromMap(Map<String, dynamic> json) {
    return Categoria(
      id: json['id'] as String? ?? '',
      nome: json['nome'] as String? ?? '',
    );
  }
}
