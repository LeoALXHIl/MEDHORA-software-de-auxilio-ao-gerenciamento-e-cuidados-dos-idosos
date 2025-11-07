import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/medicamento_controller.dart';
import '../controllers/auth_controller.dart';
import '../models/historico.dart';

class HistoricoView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final medicamentoController = Provider.of<MedicamentoController>(context);
    final authController = Provider.of<AuthController>(context);
    final userId = authController.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: Text('Histórico de Medicamentos')),
      body: StreamBuilder<List<Historico>>(
        stream: medicamentoController.getHistorico(userId),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final historico = snapshot.data!;
            return ListView.builder(
              itemCount: historico.length,
              itemBuilder: (context, index) {
                final hist = historico[index];
                return ListTile(
                  title: Text('Medicamento ID: ${hist.medicamentoId}'),
                  subtitle: Text(
                    '${hist.dataHora} - Tomado: ${hist.tomado ? 'Sim' : 'Não'}',
                  ),
                );
              },
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
