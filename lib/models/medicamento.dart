class Medicamento {
  final String id;
  final String nome;
  final String dosagem;
  final String horario;
  final String frequencia;
  final String observacoes;
  final bool tomado;
  final String usuarioId;

  Medicamento({
    required this.id,
    required this.nome,
    required this.dosagem,
    required this.horario,
    required this.frequencia,
    this.observacoes = '',
    this.tomado = false,
    required this.usuarioId,
  });

  factory Medicamento.fromMap(Map<String, dynamic> map) {
    return Medicamento(
      id: map['id'] ?? '',
      nome: map['nome'] ?? '',
      dosagem: map['dosagem'] ?? '',
      horario: map['horario'] ?? '',
      frequencia: map['frequencia'] ?? '',
      observacoes: map['observacoes'] ?? '',
      tomado: map['tomado'] ?? false,
      usuarioId: map['usuarioId'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'dosagem': dosagem,
      'horario': horario,
      'frequencia': frequencia,
      'observacoes': observacoes,
      'tomado': tomado,
      'usuarioId': usuarioId,
    };
  }
}
