sed -i 's/final int totalStamps;//' lib/screens/business/business_analytics_screen.dart
sed -i 's/final int uniqueCustomers;//' lib/screens/business/business_analytics_screen.dart
sed -i 's/final int rewardsRedeemed;//' lib/screens/business/business_analytics_screen.dart
sed -i 's/final int activeCardsCount;//' lib/screens/business/business_analytics_screen.dart
sed -i 's/final List<ActivityLogItem> activityLogs;//' lib/screens/business/business_analytics_screen.dart
sed -i '/required this.totalStamps,/d' lib/screens/business/business_analytics_screen.dart
sed -i '/required this.uniqueCustomers,/d' lib/screens/business/business_analytics_screen.dart
sed -i '/required this.rewardsRedeemed,/d' lib/screens/business/business_analytics_screen.dart
sed -i '/required this.activeCardsCount,/d' lib/screens/business/business_analytics_screen.dart
sed -i '/required this.activityLogs,/d' lib/screens/business/business_analytics_screen.dart
sed -i '1i import '"'"'package:provider/provider.dart'"'"';\nimport '"'"'../../providers/loyalty_provider.dart'"'"';' lib/screens/business/business_analytics_screen.dart
sed -i 's/Widget build(BuildContext context) {/Widget build(BuildContext context) {\n    final provider = context.watch<LoyaltyProvider>();\n    final totalStamps = provider.totalStampsGiven;\n    final uniqueCustomers = provider.uniqueCustomers;\n    final rewardsRedeemed = provider.totalRewardsRedeemed;\n    final activeCardsCount = provider.walletCards.length;\n    final activityLogs = provider.activityLogs;/g' lib/screens/business/business_analytics_screen.dart
