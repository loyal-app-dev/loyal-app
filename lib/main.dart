import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'core/theme/app_theme.dart';
import 'models/stamp_card_model.dart';
import 'models/activity_log_item.dart';
import 'screens/member/member_wallet_screen.dart';
import 'screens/member/member_scan_screen.dart';
import 'screens/member/member_profile_screen.dart';
import 'screens/business/business_analytics_screen.dart';
import 'screens/business/business_scanner_screen.dart';

void main() {
  runApp(const LoyalApp());
}

class LoyalApp extends StatelessWidget {
  const LoyalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LOYAL. 1.0',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainShell(),
    );
  }
}

// ============================================================================
// MODELE DANYCH I KOMPONENTY GRAFICZNE KART
// ============================================================================
// ============================================================================
// GŁÓWNA POWŁOKA APLIKACJI + SYNCHRONIZACJA MIĘDZY DWOMA TELEFONAMI
// ============================================================================

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  // Kanał synchronizacji na żywo między dwoma telefonami
  static const String _syncTopicUrl = 'https://ntfy.sh/loyal_app_sync_kozakufa_v1';
  Timer? _syncTimer;
  String _lastEventId = '';

  bool isBusinessMode = false;
  int memberTabIndex = 0;
  int businessTabIndex = 0;

  // Realne statystyki dla wersji 1.0
  int totalStampsGiven = 19;
  int uniqueCustomers = 3;
  int totalRewardsRedeemed = 1;

  late List<StampCardModel> walletCards;
  late List<ActivityLogItem> activityLogs;

  @override
  void initState() {
    super.initState();
    walletCards = [
      StampCardModel(
        id: 'northstar',
        shopName: 'Northstar Coffee',
        rewardTitle: 'FREE COFFEE',
        ruleText: 'Collect 10 · Get free coffee',
        currentStamps: 8,
        maxStamps: 10,
        columnsPerRow: 5,
        expiresDate: 'Expires 28 Jun 2026',
        icon: Icons.coffee_outlined,
        themeColor: AppTheme.accentCoral,
        cardTint: const Color(0xFFFFF8F5),
        iconBgColor: const Color(0xFFFCE6DF),
      ),
      StampCardModel(
        id: 'sunday',
        shopName: 'Sunday Bakery',
        rewardTitle: 'FRESH PASTRY',
        ruleText: 'Collect 6 · Get fresh pastry',
        currentStamps: 4,
        maxStamps: 6,
        columnsPerRow: 6,
        expiresDate: 'Expires 14 Jul 2026',
        icon: Icons.bakery_dining_outlined,
        themeColor: AppTheme.accentPurple,
        cardTint: const Color(0xFFFAF9FE),
        iconBgColor: const Color(0xFFEDE8FA),
      ),
      StampCardModel(
        id: 'greenhouse',
        shopName: 'Greenhouse',
        rewardTitle: '£15 REWARD',
        ruleText: 'Collect 8 · Get £15 reward',
        currentStamps: 5,
        maxStamps: 8,
        columnsPerRow: 4,
        expiresDate: 'Expires 02 Aug 2026',
        icon: Icons.eco_outlined,
        themeColor: AppTheme.primaryGreen,
        cardTint: const Color(0xFFF6FAF7),
        iconBgColor: const Color(0xFFE3EFE8),
      ),
    ];

    activityLogs = [
      ActivityLogItem(
        initials: 'AM',
        customerName: 'Alex Morgan',
        actionText: 'Northstar Coffee · 8/10 stamps',
        timeLabel: 'Active card',
        bgColor: AppTheme.softCoralBg,
        textColor: AppTheme.accentCoral,
      ),
    ];

    // Nasłuchiwanie zdarzeń z drugiego telefonu co 2 sekundy
    _syncTimer = Timer.periodic(const Duration(seconds: 2), (_) => _pollRemoteEvents());
  }

  @override
  void dispose() {
    _syncTimer?.cancel();
    super.dispose();
  }

  Future<void> _sendRemoteEvent(Map<String, dynamic> data) async {
    try {
      await http.post(
        Uri.parse(_syncTopicUrl),
        body: jsonEncode(data),
      );
    } catch (_) {
      // Ignoruj błędy sieci w trybie offline
    }
  }

  Future<void> _pollRemoteEvents() async {
    try {
      final res = await http.get(Uri.parse('$_syncTopicUrl/json?poll=1&since=5s'));
      if (res.statusCode == 200 && res.body.trim().isNotEmpty) {
        final lines = res.body.trim().split('\n');
        for (final line in lines) {
          final Map<String, dynamic> wrapper = jsonDecode(line);
          final String id = wrapper['id'] ?? '';
          if (id.isNotEmpty && id != _lastEventId) {
            _lastEventId = id;
            final String? rawMsg = wrapper['message'];
            if (rawMsg != null && rawMsg.startsWith('{')) {
              final Map<String, dynamic> payload = jsonDecode(rawMsg);
              _applySyncedPayload(payload);
            }
          }
        }
      }
    } catch (_) {}
  }

  void _applySyncedPayload(Map<String, dynamic> payload) {
    final String type = payload['type'] ?? '';
    final String cardId = payload['cardId'] ?? 'northstar';

    setState(() {
      if (type == 'ADD_STAMP') {
        final int newCount = payload['stamps'] ?? 0;
        for (final c in walletCards) {
          if (c.id == cardId) {
            c.currentStamps = newCount.clamp(0, c.maxStamps);
          }
        }
      } else if (type == 'REDEEM_REWARD') {
        for (final c in walletCards) {
          if (c.id == cardId) {
            c.currentStamps = 0;
          }
        }
      } else if (type == 'NEW_CARD_ADDED') {
        uniqueCustomers = payload['uniqueCustomers'] ?? uniqueCustomers;
      }
    });
  }

  void _handleBusinessStampAdded(String customerName, String cardId, int newStampCount, int maxStamps) {
    setState(() {
      totalStampsGiven++;
      for (final c in walletCards) {
        if (c.id == cardId) {
          c.currentStamps = newStampCount.clamp(0, c.maxStamps);
        }
      }
      activityLogs.insert(
        0,
        ActivityLogItem(
          initials: _getInitials(customerName),
          customerName: customerName,
          actionText: '+1 stamp added ($newStampCount/$maxStamps)',
          timeLabel: 'Just now',
          bgColor: AppTheme.softGreenBg,
          textColor: AppTheme.primaryGreen,
        ),
      );
    });

    _sendRemoteEvent({
      'type': 'ADD_STAMP',
      'cardId': cardId,
      'stamps': newStampCount,
    });
  }

  void _handleBusinessRewardGranted(String customerName, String cardId) {
    setState(() {
      totalRewardsRedeemed++;
      for (final c in walletCards) {
        if (c.id == cardId) {
          c.currentStamps = 0;
        }
      }
      activityLogs.insert(
        0,
        ActivityLogItem(
          initials: _getInitials(customerName),
          customerName: customerName,
          actionText: 'Reward redeemed · Stamps reset to 0',
          timeLabel: 'Just now',
          bgColor: AppTheme.softGoldBg,
          textColor: AppTheme.accentGold,
        ),
      );
    });

    _sendRemoteEvent({
      'type': 'REDEEM_REWARD',
      'cardId': cardId,
    });
  }

  void _handleNewCardAddedByMember(StampCardModel newCard) {
    setState(() {
      walletCards.insert(0, newCard);
      uniqueCustomers++;
      activityLogs.insert(
        0,
        ActivityLogItem(
          initials: 'AM',
          customerName: 'Alex Morgan',
          actionText: 'Joined ${newCard.shopName} loyalty card',
          timeLabel: 'Just now',
          bgColor: AppTheme.softPurpleBg,
          textColor: AppTheme.accentPurple,
        ),
      );
    });

    _sendRemoteEvent({
      'type': 'NEW_CARD_ADDED',
      'uniqueCustomers': uniqueCustomers,
    });
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name.substring(0, min(2, name.length)).toUpperCase() : 'CU';
  }

  @override
  Widget build(BuildContext context) {
    final StampCardModel activePrimaryCard = walletCards.isNotEmpty
        ? walletCards.first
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
                      InkWell(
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
                    ],
                  ),
                ),
              ),
            ),
            body: isBusinessMode
                ? _buildBusinessBody()
                : _buildMemberBody(activePrimaryCard),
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

  Widget _buildMemberBody(StampCardModel primaryCard) {
    switch (memberTabIndex) {
      case 0:
        return MemberWalletScreen(
          cards: walletCards,
          onCardsChanged: () => setState(() {}),
          onAddCard: _handleNewCardAddedByMember,
          onRewardCollectedLocally: (card) {
            _handleBusinessRewardGranted('Alex Morgan', card.id);
          },
        );
      case 1:
        return MemberScanScreen(activeCard: primaryCard);
      case 2:
      default:
        return const MemberProfileScreen();
    }
  }

  Widget _buildBusinessBody() {
    switch (businessTabIndex) {
      case 0:
        return BusinessAnalyticsScreen(
          totalStamps: totalStampsGiven,
          uniqueCustomers: uniqueCustomers,
          rewardsRedeemed: totalRewardsRedeemed,
          activeCardsCount: walletCards.length,
          activityLogs: activityLogs,
          onOpenScanner: () => setState(() => businessTabIndex = 1),
        );
      case 1:
      default:
        return BusinessScannerScreen(
          onStampAdded: _handleBusinessStampAdded,
          onRewardGranted: _handleBusinessRewardGranted,
        );
    }
  }

  // Smukły, niski pasek dolny bez podpisów pod ikonkami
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

// ============================================================================
// WIDOKI KLIENTA (MEMBER) - PRAWDZIWE KODY QR + SKANOWANIE NOWEJ KARTY
// ============================================================================

