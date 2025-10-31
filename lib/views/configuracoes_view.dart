import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';

class ConfiguracoesView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Configurações')),
      body: ListView(
        children: [
          ListTile(
            title: Text('Perfil'),
            onTap: () {
              // Navegar para edição de perfil
            },
          ),
          ListTile(
            title: Text('Notificações'),
            onTap: () {
              // Configurar notificações
            },
          ),
          ListTile(
            title: Text('Sobre'),
            onTap: () {
              // Mostrar informações sobre o app
            },
          ),
          ListTile(
            title: Text('Sair'),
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
