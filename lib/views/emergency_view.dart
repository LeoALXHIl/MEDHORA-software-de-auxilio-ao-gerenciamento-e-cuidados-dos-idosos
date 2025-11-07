import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_tts/flutter_tts.dart';

class EmergencyView extends StatefulWidget {
  @override
  _EmergencyViewState createState() => _EmergencyViewState();
}

class _EmergencyViewState extends State<EmergencyView> {
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _speakEmergencyMessage();
  }

  Future<void> _speakEmergencyMessage() async {
    await flutterTts.setLanguage("pt-BR");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak("Modo de emergência ativado. Contatando serviços de emergência.");
  }

  Future<void> _callEmergency() async {
    const emergencyNumber = '192'; // SAMU no Brasil
    final Uri launchUri = Uri(scheme: 'tel', path: emergencyNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Não foi possível fazer a ligação')),
      );
    }
  }

  Future<void> _sendEmergencySMS() async {
    const emergencyNumber = '192';
    final Uri launchUri = Uri(scheme: 'sms', path: emergencyNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Não foi possível enviar SMS')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade50,
      appBar: AppBar(
        backgroundColor: Colors.red.shade600,
        title: Text('EMERGÊNCIA', style: TextStyle(fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Alerta visual
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.red.shade600, width: 4),
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: 80,
                  color: Colors.red.shade600,
                ),
              ),
              SizedBox(height: 32),

              Text(
                'EMERGÊNCIA',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade600,
                ),
              ),
              SizedBox(height: 16),

              Text(
                'Serviços de emergência serão contactados imediatamente.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
              ),
              SizedBox(height: 48),

              // Botões de ação
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _callEmergency,
                      icon: Icon(Icons.phone),
                      label: Text('Ligar para SAMU'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade600,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _sendEmergencySMS,
                      icon: Icon(Icons.message),
                      label: Text('Enviar SMS'),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.red.shade600),
                        foregroundColor: Colors.red.shade600,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),

              // Contatos de emergência
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contatos de Emergência',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      ListTile(
                        leading: Icon(Icons.phone, color: Colors.red.shade600),
                        title: Text('SAMU'),
                        subtitle: Text('192'),
                        onTap: _callEmergency,
                      ),
                      ListTile(
                        leading: Icon(Icons.phone, color: Colors.blue.shade600),
                        title: Text('Polícia'),
                        subtitle: Text('190'),
                        onTap: () async {
                          const policeNumber = '190';
                          final Uri launchUri = Uri(scheme: 'tel', path: policeNumber);
                          if (await canLaunchUrl(launchUri)) {
                            await launchUrl(launchUri);
                          }
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.phone, color: Colors.orange.shade600),
                        title: Text('Bombeiros'),
                        subtitle: Text('193'),
                        onTap: () async {
                          const fireNumber = '193';
                          final Uri launchUri = Uri(scheme: 'tel', path: fireNumber);
                          if (await canLaunchUrl(launchUri)) {
                            await launchUrl(launchUri);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 32),

              // Botão para sair do modo emergência
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(
                  'Cancelar Emergência',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }
}
