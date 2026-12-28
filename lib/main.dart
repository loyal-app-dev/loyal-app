import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'models/stamp_card_model.dart';
import 'providers/loyalty_provider.dart';
import 'screens/member/member_wallet_screen.dart';
import 'screens/member/member_scan_screen.dart';
import 'screens/member/member_profile_screen.dart';
import 'screens/business/business_analytics_screen.dart';
import 'screens/business/business_scanner_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/auth/auth_gate.dart';
import 'providers/auth_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoyaltyProvider()),
        ChangeNotifierProvider(create: (_) => AppAuthProvider()),
      ],
      
      child: const LoyalApp(),
    ),
  );
}

class LoyalApp extends StatelessWidget {
  const LoyalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LOYAL. 1.0',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AuthGate(),
    );
  }
}

class MainShell extends StatefulWidget {
  final String forcedRole;
  const MainShell({super.key, required this.forcedRole});


  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late bool isBusinessMode;
  @override
  void initState() {
    super.initState();
    isBusinessMode = widget.forcedRole == 'BUSINESS';
  }
  int memberTabIndex = 0;
  int businessTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Odczyt z Providera na potrzeby dolnego paska / aktywnej karty
    final provider = context.watch<LoyaltyProvider>();
    final StampCardModel activePrimaryCard = provider.walletCards.isNotEmpty
        ? provider.walletCards.first
        : StampCardModel(
            id: 'northstar',
            shopName: 'Northstar Coffee',
            rewardTitle: 'FREE COFFEE',
            ruleText: 'Collect 10 · Get free coffee',
            currentStamps: 0,
            maxStamps: 10,
            columnsPerRow: 5,
            expiresDate: 'Expires 28 Jun 2026',
            icon: Icons.coffee_outlined,
            themeColor: AppTheme.accentCoral,
            cardTint: const Color(0xFFFFF8F5),
            iconBgColor: const Color(0xFFFCE6DF),
          );

    return Scaffold(
      backgroundColor: const Color(0xFF2B2B2B),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Scaffold(
            backgroundColor: AppTheme.backgroundCream,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(bottom: BorderSide(color: AppTheme.borderLight, width: 1)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: SafeArea(
                  bottom: false,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.6,
                            color: AppTheme.darkText,
                          ),
                          children: [
                            TextSpan(text: 'LOYAL'),
                            TextSpan(text: '.', style: TextStyle(color: AppTheme.accentCoral)),
                          ],
                        ),
                      ),
                      Visibility(
                        visible: false,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => setState(() => isBusinessMode = !isBusinessMode),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppTheme.softGreenBg,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  isBusinessMode ? 'BUSINESS' : 'MEMBER',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.0,
                                    color: AppTheme.primaryGreen,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.swap_horiz, size: 14, color: AppTheme.primaryGreen),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            body: isBusinessMode ? _buildBusinessBody(provider) : _buildMemberBody(activePrimaryCard, provider),
            bottomNavigationBar: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: AppTheme.borderLight, width: 1)),
              ),
              child: isBusinessMode ? _buildBusinessBottomNav() : _buildMemberBottomNav(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMemberBody(StampCardModel primaryCard, LoyaltyProvider provider) {
    switch (memberTabIndex) {
      case 0:
        return const MemberWalletScreen(); // Usunięte parametry, Wallet czyta z contextu!
      case 1:
        return MemberScanScreen(activeCard: primaryCard);
      case 2:
      default:
        return const MemberProfileScreen();
    }
  }

  Widget _buildBusinessBody(LoyaltyProvider provider) {
    switch (businessTabIndex) {
      case 0:
        return BusinessAnalyticsScreen(
          onOpenScanner: () => setState(() => businessTabIndex = 1),
        );
      case 1:
      default:
        return const BusinessScannerScreen(); // Usunięte parametry!
    }
  }

  Widget _buildMemberBottomNav() {
    return NavigationBar(
      height: 52,
      elevation: 0,
      backgroundColor: Colors.white,
      indicatorColor: AppTheme.softGreenBg,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      selectedIndex: memberTabIndex,
      onDestinationSelected: (i) => setState(() => memberTabIndex = i),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.account_balance_wallet_outlined, size: 22),
          selectedIcon: Icon(Icons.account_balance_wallet, color: AppTheme.primaryGreen, size: 22),
          label: 'Wallet',
        ),
        NavigationDestination(
          icon: Icon(Icons.qr_code_scanner, size: 22),
          selectedIcon: Icon(Icons.qr_code_scanner, color: AppTheme.primaryGreen, size: 22),
          label: 'Scan',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline, size: 22),
          selectedIcon: Icon(Icons.person, color: AppTheme.primaryGreen, size: 22),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _buildBusinessBottomNav() {
    return NavigationBar(
      height: 52,
      elevation: 0,
      backgroundColor: Colors.white,
      indicatorColor: AppTheme.softGreenBg,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      selectedIndex: businessTabIndex,
      onDestinationSelected: (i) => setState(() => businessTabIndex = i),
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.grid_view_outlined, size: 22),
          selectedIcon: Icon(Icons.grid_view_rounded, color: AppTheme.primaryGreen, size: 22),
          label: 'Analytics',
        ),
        NavigationDestination(
          icon: Icon(Icons.qr_code_scanner, size: 22),
          selectedIcon: Icon(Icons.qr_code_scanner, color: AppTheme.primaryGreen, size: 22),
          label: 'Scanner',
        ),
      ],
    );
  }
}
