import 'package:firebase_auth/firebase_auth.dart';
import '../dataconnect_generated/default.dart';


import '../dataconnect_generated/default.dart';



class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<UserCredential?> signInWithEmailPassword(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  Future<UserCredential?> registerWithEmailPassword(String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);

      if (credential.user != null) {
        // DataConnect: Assign user role to Postgres database upon creation
        String role = 'MEMBER';
        if (email.contains('business')) {
           role = 'BUSINESS';
        }

        await DefaultConnector.instance.createUser(
          id: credential.user!.uid,
          email: email,
          role: role,).execute();
      }

      return credential;
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
