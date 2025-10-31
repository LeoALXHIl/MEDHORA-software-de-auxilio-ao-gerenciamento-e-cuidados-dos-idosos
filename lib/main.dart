import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'firebase_options.dart';
import 'controllers/auth_controller.dart';
import 'controllers/medicamento_controller.dart';
import 'controllers/dispenser_controller.dart';
import 'views/login_view.dart';
import 'views/dashboard_view.dart';
import 'views/medicamento_view.dart';
import 'views/historico_view.dart';
import 'views/configuracoes_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Inicializar notificações
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('app_icon');
  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );
  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => MedicamentoController()),
        ChangeNotifierProvider(create: (_) => DispenserController()),
      ],
      child: MaterialApp(
        title: 'MedHora',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => LoginView(),
          '/dashboard': (context) => DashboardView(),
          '/medicamento': (context) => MedicamentoView(),
          '/historico': (context) => HistoricoView(),
          '/configuracoes': (context) => ConfiguracoesView(),
        },
      ),
    );
  }
}
