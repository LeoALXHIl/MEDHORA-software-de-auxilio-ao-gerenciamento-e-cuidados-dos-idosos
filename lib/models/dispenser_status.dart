class DispenserStatus {
  final String id;
  final String usuarioId;
  final bool aberto;
  final bool medicamentoRetirado;
  final bool falha;
  final DateTime ultimaAtualizacao;

  DispenserStatus({
    required this.id,
    required this.usuarioId,
    required this.aberto,
    required this.medicamentoRetirado,
    required this.falha,
    required this.ultimaAtualizacao,
  });

  factory DispenserStatus.fromMap(Map<String, dynamic> map) {
    return DispenserStatus(
      id: map['id'] ?? '',
      usuarioId: map['usuarioId'] ?? '',
      aberto: map['aberto'] ?? false,
      medicamentoRetirado: map['medicamentoRetirado'] ?? false,
      falha: map['falha'] ?? false,
      ultimaAtualizacao: DateTime.parse(
        map['ultimaAtualizacao'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuarioId': usuarioId,
      'aberto': aberto,
      'medicamentoRetirado': medicamentoRetirado,
      'falha': falha,
      'ultimaAtualizacao': ultimaAtualizacao.toIso8601String(),
    };
  }
}
