import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:provider/provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'firebase_options.dart';
import 'controllers/auth_controller.dart';
import 'controllers/medicamento_controller.dart';
import 'controllers/dispenser_controller.dart';
import 'controllers/theme_controller.dart';
import 'controllers/notification_controller.dart';
import 'views/login_view.dart';
import 'views/dashboard_view.dart';
import 'views/medicamento_view.dart';
import 'views/historico_view.dart';
import 'views/configuracoes_view.dart';
import 'views/profile_view.dart';
import 'views/emergency_view.dart';
import 'views/reports_view.dart';
import 'views/notifications_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Inicializar notificações
  final notificationController = NotificationController();
  await notificationController.initialize();

  // Inicializar dispenser controller
  final dispenserController = DispenserController();
  dispenserController.conectarMQTT();

  runApp(MyApp(notificationController));
}

class MyApp extends StatelessWidget {
  final NotificationController notificationController;

  MyApp(this.notificationController);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => MedicamentoController()),
        ChangeNotifierProvider(create: (_) => DispenserController()),
        ChangeNotifierProvider(create: (_) => ThemeController()),
        Provider.value(value: notificationController),
      ],
      child: Consumer<ThemeController>(
        builder: (context, themeController, child) {
          return MaterialApp(
            title: 'MedHora',
            theme: themeController.getTheme(),
            initialRoute: '/login',
        routes: {
          '/login': (context) => LoginView(),
          '/dashboard': (context) => DashboardView(),
          '/medicamento': (context) => MedicamentoView(),
          '/historico': (context) => HistoricoView(),
          '/configuracoes': (context) => ConfiguracoesView(),
          '/profile': (context) => ProfileView(),
          '/emergency': (context) => EmergencyView(),
          '/reports': (context) => ReportsView(),
          '/notifications': (context) => NotificationsView(),
        },
          );
        },
      ),
    );
  }
}
