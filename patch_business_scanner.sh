sed -i 's/final void Function(String customerName, String cardId, int newStampCount, int maxStamps)//' lib/screens/business/business_scanner_screen.dart
sed -i 's/onStampAdded;//' lib/screens/business/business_scanner_screen.dart
sed -i 's/final void Function(String customerName, String cardId) onRewardGranted;//' lib/screens/business/business_scanner_screen.dart
sed -i '/required this.onStampAdded,/d' lib/screens/business/business_scanner_screen.dart
sed -i '/required this.onRewardGranted,/d' lib/screens/business/business_scanner_screen.dart
sed -i '1i import '"'"'package:provider/provider.dart'"'"';\nimport '"'"'../../providers/loyalty_provider.dart'"'"';' lib/screens/business/business_scanner_screen.dart
sed -i 's/widget.onStampAdded(scannedCustomerName, scannedCardId, customerStamps + 1, customerMaxStamps);/context.read<LoyaltyProvider>().addStamp(scannedCustomerName, scannedCardId, customerStamps + 1, customerMaxStamps);/g' lib/screens/business/business_scanner_screen.dart
sed -i 's/widget.onRewardGranted(scannedCustomerName, scannedCardId);/context.read<LoyaltyProvider>().grantReward(scannedCustomerName, scannedCardId);/g' lib/screens/business/business_scanner_screen.dart
