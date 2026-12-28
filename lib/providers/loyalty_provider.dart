import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../models/stamp_card_model.dart';
import '../models/activity_log_item.dart';

class LoyaltyProvider extends ChangeNotifier {
  int totalStampsGiven = 19;
  int uniqueCustomers = 3;
  int totalRewardsRedeemed = 1;

  List<StampCardModel> walletCards = [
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

  List<ActivityLogItem> activityLogs = [
    ActivityLogItem(
      initials: 'AM',
      customerName: 'Alex Morgan',
      actionText: 'Northstar Coffee · 8/10 stamps',
      timeLabel: 'Active card',
      bgColor: AppTheme.softCoralBg,
      textColor: AppTheme.accentCoral,
    ),
  ];

  void addStamp(String customerName, String cardId, int newStampCount, int maxStamps) {
    totalStampsGiven++;
    for (var c in walletCards) {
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
    notifyListeners();
  }

  void grantReward(String customerName, String cardId) {
    totalRewardsRedeemed++;
    for (var c in walletCards) {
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
    notifyListeners();
  }

  void addCard(StampCardModel newCard) {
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
    notifyListeners();
  }

  void removeCard(String cardId) {
    walletCards.removeWhere((c) => c.id == cardId);
    notifyListeners();
  }

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name.substring(0, min(2, name.length)).toUpperCase() : 'CU';
  }
}