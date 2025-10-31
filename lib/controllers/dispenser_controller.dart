import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import '../models/dispenser_status.dart';

class DispenserController with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late MqttServerClient client;

  void conectarMQTT() {
    client = MqttServerClient('broker.hivemq.com', 'flutter_client');
    client.logging(on: false);
    client.keepAlivePeriod = 20;
    client.onDisconnected = onDisconnected;
    client.onConnected = onConnected;
    client.onSubscribed = onSubscribed;

    final connMessage = MqttConnectMessage()
        .withClientIdentifier('flutter_client')
        .startClean()
        .withWillQos(MqttQos.atLeastOnce);
    client.connectionMessage = connMessage;

    try {
      client.connect();
    } catch (e) {
      print('Erro ao conectar MQTT: $e');
    }
  }

  void onConnected() {
    print('Conectado ao broker MQTT');
    client.subscribe('medhora/dispenser/status', MqttQos.atLeastOnce);
    client.updates!.listen((List<MqttReceivedMessage<MqttMessage>> c) {
      final MqttPublishMessage recMess = c[0].payload as MqttPublishMessage;
      final pt = MqttPublishPayload.bytesToStringAsString(
        recMess.payload.message,
      );
      print('Mensagem recebida: $pt');
      // Processar mensagem e atualizar status
    });
  }

  void onDisconnected() {
    print('Desconectado do broker MQTT');
  }

  void onSubscribed(String topic) {
    print('Inscrito no tópico: $topic');
  }

  Future<void> atualizarStatusDispenser(DispenserStatus status) async {
    await _firestore
        .collection('dispenser_status')
        .doc(status.id)
        .set(status.toMap());
  }

  Stream<DispenserStatus?> getStatusDispenser(String usuarioId) {
    return _firestore
        .collection('dispenser_status')
        .where('usuarioId', isEqualTo: usuarioId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.isNotEmpty
              ? DispenserStatus.fromMap(snapshot.docs.first.data())
              : null,
        );
  }

  void publicarComando(String comando) {
    final builder = MqttClientPayloadBuilder();
    builder.addString(comando);
    client.publishMessage(
      'medhora/dispenser/comandos',
      MqttQos.atLeastOnce,
      builder.payload!,
    );
  }
}
