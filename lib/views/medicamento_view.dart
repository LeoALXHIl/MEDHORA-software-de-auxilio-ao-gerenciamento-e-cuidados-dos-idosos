import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/medicamento_controller.dart';
import '../controllers/auth_controller.dart';
import '../models/medicamento.dart';

class MedicamentoView extends StatefulWidget {
  @override
  _MedicamentoViewState createState() => _MedicamentoViewState();
}

class _MedicamentoViewState extends State<MedicamentoView> {
  final _nomeController = TextEditingController();
  final _dosagemController = TextEditingController();
  final _horarioController = TextEditingController();
  final _frequenciaController = TextEditingController();
  final _observacoesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final medicamentoController = Provider.of<MedicamentoController>(context);
    final authController = Provider.of<AuthController>(context);
    final userId = authController.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(title: Text('Adicionar Medicamento')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nomeController,
              decoration: InputDecoration(labelText: 'Nome do Medicamento'),
            ),
            TextField(
              controller: _dosagemController,
              decoration: InputDecoration(labelText: 'Dosagem'),
            ),
            TextField(
              controller: _horarioController,
              decoration: InputDecoration(labelText: 'Horário (HH:MM)'),
            ),
            TextField(
              controller: _frequenciaController,
              decoration: InputDecoration(
                labelText: 'Frequência (ex: 2x ao dia)',
              ),
            ),
            TextField(
              controller: _observacoesController,
              decoration: InputDecoration(labelText: 'Observações'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final med = Medicamento(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  nome: _nomeController.text,
                  dosagem: _dosagemController.text,
                  horario: _horarioController.text,
                  frequencia: _frequenciaController.text,
                  observacoes: _observacoesController.text,
                  usuarioId: userId,
                );
                await medicamentoController.adicionarMedicamento(med);
                Navigator.pop(context);
              },
              child: Text('Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
