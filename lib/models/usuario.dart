class Usuario {
  final String id;
  final String nome;
  final String email;
  final String tipo; // 'idoso', 'familiar', 'cuidador'

  Usuario({
    required this.id,
    required this.nome,
    required this.email,
    required this.tipo,
  });

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'] ?? '',
      nome: map['nome'] ?? '',
      email: map['email'] ?? '',
      tipo: map['tipo'] ?? 'idoso',
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'nome': nome, 'email': email, 'tipo': tipo};
  }
}
