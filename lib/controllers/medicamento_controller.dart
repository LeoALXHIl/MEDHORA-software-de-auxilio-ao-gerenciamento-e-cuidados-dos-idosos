import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/medicamento.dart';
import '../models/historico.dart';

class MedicamentoController with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> adicionarMedicamento(Medicamento medicamento) async {
    await _firestore
        .collection('medicamentos')
        .doc(medicamento.id)
        .set(medicamento.toMap());
  }

  Future<void> atualizarMedicamento(
    String id,
    Map<String, dynamic> updates,
  ) async {
    await _firestore.collection('medicamentos').doc(id).update(updates);
  }

  Future<void> deletarMedicamento(String id) async {
    await _firestore.collection('medicamentos').doc(id).delete();
  }

  Stream<List<Medicamento>> getMedicamentos(String usuarioId) {
    return _firestore
        .collection('medicamentos')
        .where('usuarioId', isEqualTo: usuarioId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Medicamento.fromMap(doc.data()))
              .toList(),
        );
  }

  Future<void> marcarComoTomado(String id) async {
    await atualizarMedicamento(id, {'tomado': true});

    // Registrar no histórico
    Historico historico = Historico(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      medicamentoId: id,
      usuarioId: '', // Preencher com o ID do usuário atual
      dataHora: DateTime.now(),
      tomado: true,
    );

    await _firestore
        .collection('historico')
        .doc(historico.id)
        .set(historico.toMap());
  }

  Stream<List<Historico>> getHistorico(String usuarioId) {
    return _firestore
        .collection('historico')
        .where('usuarioId', isEqualTo: usuarioId)
        .orderBy('dataHora', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Historico.fromMap(doc.data()))
              .toList(),
        );
  }
}
