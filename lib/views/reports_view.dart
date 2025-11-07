import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../controllers/medicamento_controller.dart';
import '../controllers/auth_controller.dart';
import '../models/medicamento.dart';

class ReportsView extends StatefulWidget {
  @override
  _ReportsViewState createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
  String _selectedPeriod = 'Semana';
  final List<String> _periods = ['Semana', 'Mês', 'Ano'];

  @override
  Widget build(BuildContext context) {
    final medicamentoController = Provider.of<MedicamentoController>(context);
    final authController = Provider.of<AuthController>(context);
    final userId = authController.currentUser?.uid ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text('Relatórios'),
        actions: [
          DropdownButton<String>(
            value: _selectedPeriod,
            items: _periods.map((String period) {
              return DropdownMenuItem<String>(
                value: period,
                child: Text(period),
              );
            }).toList(),
            onChanged: (String? newValue) {
              setState(() {
                _selectedPeriod = newValue!;
              });
            },
            underline: SizedBox(),
            icon: Icon(Icons.arrow_drop_down, color: Colors.white),
          ),
        ],
      ),
      body: StreamBuilder<List<Medicamento>>(
        stream: medicamentoController.getMedicamentos(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Erro ao carregar dados'));
          }

          final medicamentos = snapshot.data ?? [];
          final adherenceData = _calculateAdherenceData(medicamentos);

          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Resumo geral
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Resumo de Adesão',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStatCard(
                              'Tomados',
                              adherenceData['taken']?.toString() ?? '0',
                              Colors.green,
                              Icons.check_circle,
                            ),
                            _buildStatCard(
                              'Atrasados',
                              adherenceData['missed']?.toString() ?? '0',
                              Colors.red,
                              Icons.cancel,
                            ),
                            _buildStatCard(
                              'Taxa',
                              '${adherenceData['rate']?.toStringAsFixed(1) ?? '0'}%',
                              Colors.blue,
                              Icons.percent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24),

                // Gráfico de adesão
                Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Adesão por Dia',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 16),
                        Container(
                          height: 200,
                          child: LineChart(
                            _buildAdherenceChart(adherenceData['dailyData'] ?? []),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24),

                // Lista de medicamentos
                Text(
                  'Medicamentos',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 8),
                ...medicamentos.map((med) => Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: med.tomado ? Colors.green.shade100 : Colors.red.shade100,
                      child: Icon(
                        med.tomado ? Icons.check : Icons.close,
                        color: med.tomado ? Colors.green : Colors.red,
                      ),
                    ),
                    title: Text(med.nome),
                    subtitle: Text('${med.dosagem} - ${med.horario}'),
                    trailing: Text(
                      med.tomado ? 'Tomado' : 'Pendente',
                      style: TextStyle(
                        color: med.tomado ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Map<String, dynamic> _calculateAdherenceData(List<Medicamento> medicamentos) {
    int taken = 0;
    int missed = 0;
    List<FlSpot> dailyData = [];

    // Simulação de dados diários (últimos 7 dias)
    for (int i = 0; i < 7; i++) {
      DateTime date = DateTime.now().subtract(Duration(days: i));
      int dayTaken = medicamentos.where((med) => med.tomado).length;
      int dayTotal = medicamentos.length;

      if (dayTotal > 0) {
        double rate = (dayTaken / dayTotal) * 100;
        dailyData.add(FlSpot(i.toDouble(), rate));
      } else {
        dailyData.add(FlSpot(i.toDouble(), 0));
      }
    }

    taken = medicamentos.where((med) => med.tomado).length;
    missed = medicamentos.where((med) => !med.tomado).length;

    double rate = medicamentos.isNotEmpty ? (taken / medicamentos.length) * 100 : 0;

    return {
      'taken': taken,
      'missed': missed,
      'rate': rate,
      'dailyData': dailyData.reversed.toList(),
    };
  }

  LineChartData _buildAdherenceChart(List<FlSpot> data) {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, meta) {
              const days = ['Dom', 'Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb'];
              if (value.toInt() >= 0 && value.toInt() < days.length) {
                return Text(days[value.toInt()], style: TextStyle(fontSize: 12));
              }
              return Text('');
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, meta) {
              return Text('${value.toInt()}%', style: TextStyle(fontSize: 12));
            },
          ),
        ),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: true),
      lineBarsData: [
        LineChartBarData(
          spots: data,
          isCurved: true,
          color: Colors.blue,
          barWidth: 3,
          belowBarData: BarAreaData(
            show: true,
            color: Colors.blue.withOpacity(0.1),
          ),
          dotData: FlDotData(show: true),
        ),
      ],
    );
  }
}
