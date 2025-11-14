import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../models/usuario.dart';

class AuthController with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<User?> login(String email, String senha) async {
    // Definir idioma para Firebase Auth
    await _auth.setLanguageCode('pt');

    // Verificar conectividade de rede
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      throw Exception('Erro ao fazer login: Sem conexão com a internet. Verifique sua rede e tente novamente.');
    }

    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: senha,
      );
      return userCredential.user;
    } catch (e) {
      if (e.toString().contains('network-request-failed')) {
        throw Exception('Erro ao fazer login: Falha na conexão com o servidor. Verifique sua internet e tente novamente.');
      } else {
        throw Exception('Erro ao fazer login: $e');
      }
    }
  }

  Future<User?> registrar(
    String email,
    String senha,
    String nome,
    String tipo,
  ) async {
    // Definir idioma para Firebase Auth
    await _auth.setLanguageCode('pt');

    // Verificar conectividade de rede
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      throw Exception('Erro ao registrar: Sem conexão com a internet. Verifique sua rede e tente novamente.');
    }

    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: senha);

      Usuario usuario = Usuario(
        id: userCredential.user!.uid,
        nome: nome,
        email: email,
        tipo: tipo,
      );

      await _firestore
          .collection('usuarios')
          .doc(usuario.id)
          .set(usuario.toMap());

      return userCredential.user;
    } catch (e) {
      if (e.toString().contains('network-request-failed')) {
        throw Exception('Erro ao registrar: Falha na conexão com o servidor. Verifique sua internet e tente novamente.');
      } else {
        throw Exception('Erro ao registrar: $e');
      }
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
