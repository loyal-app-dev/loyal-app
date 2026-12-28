import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import '../dataconnect_generated/default.dart';




class AppAuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  String _userRole = 'MEMBER';

  AppAuthProvider() {
    _authService.authStateChanges.listen((User? user) async {
      _user = user;

      if (user != null) {
        // Fetch Real Postgres Data
        try {
           final userRecord = await DefaultConnector.instance.getUserById(id: user.uid).execute();
           if (userRecord.data.user != null) {
             _userRole = userRecord.data.user!.role;
           }
        } catch(e) {
           debugPrint("DB Fetch Error: $e");
           // Fallback to mock logic if postgres fails
           _userRole = (user.email != null && user.email!.contains('business')) ? 'BUSINESS' : 'MEMBER';
        }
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
