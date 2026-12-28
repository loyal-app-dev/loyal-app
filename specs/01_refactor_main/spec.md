# Specyfikacja techniczna

Struktura docelowa do utworzenia w `lib/`:
- `models/`
  - `stamp_card_model.dart`
  - `activity_log_item.dart`
- `widgets/`
  - `ticket_divider.dart`
  - `scanner_reticle.dart`
- `screens/member/`
  - `member_wallet_screen.dart`
  - `member_scan_screen.dart`
  - `member_profile_screen.dart`
- `screens/business/`
  - `business_analytics_screen.dart`
  - `business_scanner_screen.dart`
- `core/theme/`
  - `app_theme.dart` (istnieje, ale trzeba upewnić się że ma poprawny kod motywu, a nie nadpisany main)
- `main.dart` (zostaje tu tylko runApp, LoyalApp i MainShell z dolną nawigacją).

Stan: Cały stan lokalny zostaje w `MainShell` na czas tego zadania, aby nie komplikować refactoringu.