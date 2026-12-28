import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AppAuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  String _userRole = 'MEMBER'; // Default role, will be fetched from DB in next steps

  AppAuthProvider() {
    _authService.authStateChanges.listen((User? user) {
      _user = user;

      // Temporary mock logic for roles until Data Connect DB is implemented
      // E.g., if email contains "business", they are a BUSINESS.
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
