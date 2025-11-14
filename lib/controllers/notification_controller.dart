import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationController {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterTts _flutterTts = FlutterTts();

  Future<void> initialize() async {
    // Inicializar notificações locais
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('app_icon');

    const InitializationSettings initializationSettings =
        InitializationSettings(android: initializationSettingsAndroid);

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Solicitar permissões para notificações
    await _firebaseMessaging.requestPermission();

    // Configurar handlers para mensagens
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);

    // Obter token FCM com tratamento de erro
    try {
      String? token = await _firebaseMessaging.getToken();
      print('FCM Token: $token');

      // Salvar token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('fcm_token', token ?? '');
    } catch (e) {
      print('Erro ao obter token FCM: $e');
      // Continuar sem token, notificações locais ainda funcionam
    }
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    print('Mensagem recebida em foreground: ${message.notification?.title}');

    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'medhora_channel',
      'MedHora Notifications',
      channelDescription: 'Notificações do MedHora',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: false,
    );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    await _flutterLocalNotificationsPlugin.show(
      0,
      message.notification?.title,
      message.notification?.body,
      platformChannelSpecifics,
      payload: 'item x',
    );

    // Falar a notificação se estiver habilitado
    if (await _isVoiceRemindersEnabled()) {
      await _speakNotification(message.notification?.body ?? '');
    }
  }

  void _handleBackgroundMessage(RemoteMessage message) {
    print('Mensagem recebida em background: ${message.notification?.title}');
  }

  Future<void> scheduleMedicationReminder(
    String medicationName,
    String dosage,
    DateTime scheduledTime,
  ) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'medhora_reminders',
      'MedHora Medication Reminders',
      channelDescription: 'Lembretes de medicamentos',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    // Converter DateTime para TZDateTime
    final tzScheduledTime = tz.TZDateTime.from(scheduledTime, tz.local);

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      medicationName.hashCode,
      'Hora do Remédio',
      'É hora de tomar $medicationName - $dosage',
      tzScheduledTime,
      platformChannelSpecifics,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );

    // Falar lembrete se habilitado
    if (await _isVoiceRemindersEnabled()) {
      await _speakReminder(medicationName, dosage);
    }
  }

  Future<void> _speakNotification(String message) async {
    await _flutterTts.setLanguage("pt-BR");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.speak(message);
  }

  Future<void> _speakReminder(String medicationName, String dosage) async {
    await _flutterTts.setLanguage("pt-BR");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.speak("É hora de tomar $medicationName, dosagem $dosage");
  }

  Future<bool> _isVoiceRemindersEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('voice_reminders_enabled') ?? true;
  }

  Future<void> cancelMedicationReminder(String medicationName) async {
    await _flutterLocalNotificationsPlugin.cancel(medicationName.hashCode);
  }

  Future<void> cancelAllReminders() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }
}
