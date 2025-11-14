
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controllers/auth_controller.dart';
import '../controllers/theme_controller.dart';

class ConfiguracoesView extends StatefulWidget {
  @override
  _ConfiguracoesViewState createState() => _ConfiguracoesViewState();
}

class _ConfiguracoesViewState extends State<ConfiguracoesView> {
  bool _voiceRemindersEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadVoiceRemindersSetting();
  }

  Future<void> _loadVoiceRemindersSetting() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _voiceRemindersEnabled = prefs.getBool('voice_reminders_enabled') ?? true;
    });
  }

  Future<void> _toggleVoiceReminders(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('voice_reminders_enabled', value);
    setState(() {
      _voiceRemindersEnabled = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);
    final themeController = Provider.of<ThemeController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Configurações'),
        actions: [
          IconButton(
            icon: Icon(themeController.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => themeController.toggleTheme(),
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Perfil'),
            subtitle: Text('Editar informações pessoais'),
            onTap: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Notificações'),
            subtitle: Text('Configurar lembretes'),
            onTap: () => Navigator.pushNamed(context, '/notifications'),
          ),
          SwitchListTile(
            secondary: Icon(Icons.palette),
            title: Text('Modo Escuro'),
            subtitle: Text('Alternar entre tema claro e escuro'),
            value: themeController.isDarkMode,
            onChanged: (value) => themeController.toggleTheme(),
          ),
          SwitchListTile(
            secondary: Icon(Icons.volume_up),
            title: Text('Lembretes por Voz'),
            subtitle: Text('Falar lembretes de medicamentos'),
            value: _voiceRemindersEnabled,
            onChanged: (value) => _toggleVoiceReminders(value),
          ),
          ListTile(
            leading: Icon(Icons.language),
            title: Text('Idioma'),
            subtitle: Text('Português (Brasil)'),
            onTap: () {
              // Alterar idioma
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Funcionalidade em desenvolvimento')),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('Sobre'),
            subtitle: Text('Versão 1.0.0'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'MedHora',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2024 MedHora Team',
                children: [
                  Text('Aplicativo para gerenciamento de medicamentos com dispenser IoT para idosos.'),
                ],
              );
            },
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.emergency, color: Colors.red),
            title: Text('Emergência', style: TextStyle(color: Colors.red)),
            subtitle: Text('Botão de pânico'),
            onTap: () {
              Navigator.pushNamed(context, '/emergency');
            },
          ),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Sair', style: TextStyle(color: Colors.red)),
            onTap: () async {
              await authController.logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}
