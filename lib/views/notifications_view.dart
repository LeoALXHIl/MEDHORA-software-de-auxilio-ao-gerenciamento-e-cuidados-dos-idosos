import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/notification_controller.dart';

class NotificationsView extends StatefulWidget {
  @override
  _NotificationsViewState createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  @override
  Widget build(BuildContext context) {
    final notificationController = Provider.of<NotificationController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Configurações de Notificações'),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Lembretes de Medicamentos'),
            subtitle: Text('Receber notificações para tomar medicamentos'),
            value: true, // TODO: Conectar com SharedPreferences
            onChanged: (value) {
              // TODO: Implementar toggle
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Funcionalidade em desenvolvimento')),
              );
            },
          ),
          SwitchListTile(
            title: Text('Notificações de Dispenser'),
            subtitle: Text('Alertas sobre o status do dispenser'),
            value: true, // TODO: Conectar com SharedPreferences
            onChanged: (value) {
              // TODO: Implementar toggle
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Funcionalidade em desenvolvimento')),
              );
            },
          ),
          SwitchListTile(
            title: Text('Lembretes de Emergência'),
            subtitle: Text('Notificações sobre contatos de emergência'),
            value: true, // TODO: Conectar com SharedPreferences
            onChanged: (value) {
              // TODO: Implementar toggle
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Funcionalidade em desenvolvimento')),
              );
            },
          ),
          ListTile(
            title: Text('Testar Notificação'),
            subtitle: Text('Enviar uma notificação de teste'),
            onTap: () async {
              await notificationController.scheduleMedicationReminder(
                'Teste',
                '1 comprimido',
                DateTime.now().add(Duration(seconds: 5)),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Notificação de teste agendada para daqui 5 segundos!')),
              );
            },
          ),
        ],
      ),
    );
  }
}
