class Historico {
  final String id;
  final String medicamentoId;
  final String usuarioId;
  final DateTime dataHora;
  final bool tomado;
  final String observacoes;

  Historico({
    required this.id,
    required this.medicamentoId,
    required this.usuarioId,
    required this.dataHora,
    required this.tomado,
    this.observacoes = '',
  });

  factory Historico.fromMap(Map<String, dynamic> map) {
    return Historico(
      id: map['id'] ?? '',
      medicamentoId: map['medicamentoId'] ?? '',
      usuarioId: map['usuarioId'] ?? '',
      dataHora: DateTime.parse(
        map['dataHora'] ?? DateTime.now().toIso8601String(),
      ),
      tomado: map['tomado'] ?? false,
      observacoes: map['observacoes'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medicamentoId': medicamentoId,
      'usuarioId': usuarioId,
      'dataHora': dataHora.toIso8601String(),
      'tomado': tomado,
      'observacoes': observacoes,
    };
  }
}
