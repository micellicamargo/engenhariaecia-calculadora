import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Retorna o uid do usuário logado (ou null se não houver).
  String? get uid => _auth.currentUser?.uid;

  /// Garante que há um usuário autenticado.
  /// Se não houver, faz login anônimo (simples e útil pra dev/uso sem conta).
  Future<void> ensureSignedIn() async {
    if (_auth.currentUser != null) return;
    await _auth.signInAnonymously();
  }
}
