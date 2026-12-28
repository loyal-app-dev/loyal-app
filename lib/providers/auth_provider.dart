import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AppAuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  String _userRole = 'MEMBER';

  AppAuthProvider() {
    _authService.authStateChanges.listen((User? user) {
      _user = user;

      // Tymczasowy mock przed definicją tabel Postgresowych w schema.gql.
      // E.g., Jeśli klient użył w emailu przy rejestracji słowa "business", przypisz mu rolę sklepu.
      if (user != null && user.email != null && user.email!.contains('business')) {
        _userRole = 'BUSINESS';
      } else {
        _userRole = 'MEMBER';
      }

      notifyListeners();
    });
  }

  User? get user => _user;
  String get userRole => _userRole;
  AuthService get authService => _authService;

  Future<void> logout() async {
    await _authService.signOut();
  }
}
