sed -i 's/final List<StampCardModel> cards;//' lib/screens/member/member_wallet_screen.dart
sed -i 's/final VoidCallback onCardsChanged;//' lib/screens/member/member_wallet_screen.dart
sed -i 's/final ValueChanged<StampCardModel> onAddCard;//' lib/screens/member/member_wallet_screen.dart
sed -i 's/final ValueChanged<StampCardModel> onRewardCollectedLocally;//' lib/screens/member/member_wallet_screen.dart
sed -i '/required this.cards,/d' lib/screens/member/member_wallet_screen.dart
sed -i '/required this.onCardsChanged,/d' lib/screens/member/member_wallet_screen.dart
sed -i '/required this.onAddCard,/d' lib/screens/member/member_wallet_screen.dart
sed -i '/required this.onRewardCollectedLocally,/d' lib/screens/member/member_wallet_screen.dart
