
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import '../controllers/theme_controller.dart';

class ConfiguracoesView extends StatelessWidget {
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
            onTap: () {
              // Configurar notificações
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Funcionalidade em desenvolvimento')),
              );
            },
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
            value: true, // TODO: Conectar com SharedPreferences
            onChanged: (value) {
              // TODO: Implementar toggle de lembretes por voz
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Funcionalidade em desenvolvimento')),
              );
            },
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
