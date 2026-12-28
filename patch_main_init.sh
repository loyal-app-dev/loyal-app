sed -i 's/import '"'"'screens\/business\/business_scanner_screen.dart'"'"';/import '"'"'screens\/business\/business_scanner_screen.dart'"'"';\nimport '"'"'package:firebase_core\/firebase_core.dart'"'"';\nimport '"'"'firebase_options.dart'"'"';\nimport '"'"'screens\/auth\/auth_gate.dart'"'"';\nimport '"'"'providers\/auth_provider.dart'"'"';/' lib/main.dart

sed -i 's/void main() {/Future<void> main() async {\n  WidgetsFlutterBinding.ensureInitialized();\n  await Firebase.initializeApp(\n    options: DefaultFirebaseOptions.currentPlatform,\n  );/' lib/main.dart

sed -i 's/ChangeNotifierProvider(/MultiProvider(\n      providers: [\n        ChangeNotifierProvider(create: (_) => LoyaltyProvider()),\n        ChangeNotifierProvider(create: (_) => AppAuthProvider()),\n      ],/g' lib/main.dart
sed -i 's/create: (context) => LoyaltyProvider(),//g' lib/main.dart
sed -i 's/home: const MainShell(),/home: const AuthGate(),/g' lib/main.dart
