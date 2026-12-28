import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../models/stamp_card_model.dart';

class MemberScanScreen extends StatefulWidget {
  final StampCardModel activeCard;

  const MemberScanScreen({super.key, required this.activeCard});

  @override
  State<MemberScanScreen> createState() => _MemberScanScreenState();
}

class _MemberScanScreenState extends State<MemberScanScreen> {
  int secondsRemaining = 30;
  List<int> digits = [4, 8, 3, 9, 2, 1];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        if (secondsRemaining > 1) {
          secondsRemaining--;
        } else {
          secondsRemaining = 30;
          final rnd = Random();
          digits = List.generate(6, (_) => rnd.nextInt(10));
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String codeStr = digits.join();
    final StampCardModel card = widget.activeCard;
    // Prawdziwy, pełny ładunek danych w kodzie QR odczytywany przez drugi telefon
    final String qrPayload =
        'LOYAL|STAMP|Alex Morgan|${card.id}|${card.shopName}|${card.currentStamps}|${card.maxStamps}|$codeStr';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 26, 20, 28),
      children: [
        const Center(
          child: Text(
            'SECURE VERIFICATION',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: AppTheme.primaryGreen,
            ),
          ),
        ),
        const SizedBox(height: 6),
        const Center(
          child: Text(
            'Scan to collect',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
              color: AppTheme.darkText,
            ),
          ),
        ),
        const SizedBox(height: 6),
        const Center(
          child: Text(
            'Show this code at the checkout to earn your\nstamp.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, height: 1.4, color: AppTheme.mutedText),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: AppTheme.borderLight),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppTheme.softGreenBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.circle, size: 8, color: Color(0xFF2E9B68)),
                        SizedBox(width: 6),
                        Text(
                          'LIVE QR CODE',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                            color: AppTheme.primaryGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '${card.shopName} (${card.currentStamps}/${card.maxStamps})',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.mutedText,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.borderLight),
                ),
                child: QrImageView(
                  data: qrPayload,
                  version: QrVersions.auto,
                  size: 200,
                  backgroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'OR ENTER THIS CODE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                  color: AppTheme.mutedText,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: digits
                    .map(
                      (d) => Container(
                    width: 42,
                    height: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.backgroundCream,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.borderLight),
                    ),
                    child: Center(
                      child: Text(
                        '$d',
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: AppTheme.darkText,
                        ),
                      ),
                    ),
                  ),
                )
                    .toList(),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.refresh, size: 16, color: AppTheme.primaryGreen),
                  const SizedBox(width: 6),
                  Text(
                    'Refreshes in ${secondsRemaining}s',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.mutedText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.softGreenBg.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Row(
            children: [
              Icon(Icons.lock_outline, color: AppTheme.primaryGreen, size: 20),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Protected and private',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.darkText,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Your code refreshes automatically every 30s for extra security.',
                      style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

