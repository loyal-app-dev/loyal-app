import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../models/stamp_card_model.dart';
import '../../widgets/ticket_divider.dart';
import '../../widgets/dashed_circle_painter.dart';

class MemberWalletScreen extends StatelessWidget {
  final List<StampCardModel> cards;
  final VoidCallback onCardsChanged;
  final ValueChanged<StampCardModel> onAddCard;
  final ValueChanged<StampCardModel> onRewardCollectedLocally;

  const MemberWalletScreen({
    super.key,
    required this.cards,
    required this.onCardsChanged,
    required this.onAddCard,
    required this.onRewardCollectedLocally,
  });

  void _showRewardModal(BuildContext context, StampCardModel card) {
    // Prawdziwy payload QR dla odbioru nagrody
    final String rewardQrPayload =
        'LOYAL|REWARD|Alex Morgan|${card.id}|${card.shopName}|${card.currentStamps}|${card.maxStamps}|847215';

    showDialog(
      context: context,
      barrierColor: const Color(0x99162820),
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: AppTheme.backgroundCream,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close, size: 18, color: AppTheme.darkText),
                  ),
                ),
              ),
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(color: card.iconBgColor, shape: BoxShape.circle),
                child: Icon(card.icon, color: card.themeColor, size: 28),
              ),
              const SizedBox(height: 14),
              const Text(
                'REWARD UNLOCKED',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                  color: AppTheme.primaryGreen,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Your coffee is on us',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Ask the cashier to scan this code on the BUSINESS phone to redeem your reward.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12.5, height: 1.4, color: AppTheme.mutedText),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.borderLight),
                ),
                child: QrImageView(
                  data: rewardQrPayload,
                  version: QrVersions.auto,
                  size: 180,
                  backgroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'OR ENTER CODE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                  color: AppTheme.mutedText,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '847 215',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.0,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    onRewardCollectedLocally(card);
                    Navigator.pop(ctx);
                  },
                  child: const Text(
                    "I've collected my reward",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteModal(BuildContext context, StampCardModel card) {
    showDialog(
      context: context,
      barrierColor: const Color(0x99162820),
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: AppTheme.backgroundCream,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.close, size: 18, color: AppTheme.darkText),
                  ),
                ),
              ),
              SizedBox(
                width: 64,
                height: 64,
                child: Stack(
                  children: [
                    Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFCE6DF),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(card.icon, color: AppTheme.accentCoral, size: 28),
                      ),
                    ),
                    Positioned(
                      right: 2,
                      bottom: 2,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFCE6DF),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.delete_outline,
                          size: 13,
                          color: AppTheme.accentCoral,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Remove this card?',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your ${card.shopName} card and its ${card.currentStamps} collected stamps will be permanently removed.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, height: 1.4, color: AppTheme.mutedText),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: const BorderSide(color: AppTheme.borderLight),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text(
                        'Keep card',
                        style: TextStyle(color: AppTheme.darkText, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentCoral,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () {
                        cards.removeWhere((c) => c.id == card.id);
                        onCardsChanged();
                        Navigator.pop(ctx);
                      },
                      child: const Text(
                        'Remove card',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Skanowanie kodu QR lokalu drugim telefonem w celu dodania karty do portfela
  void _showAddCardScannerModal(BuildContext context) {
    bool scanned = false;
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Add loyalty card',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    icon: const Icon(Icons.close, size: 20),
                  ),
                ],
              ),
              const Text(
                'Scan a Shop QR code from the BUSINESS phone (Analytics -> Shop QR) or add a demo card below.',
                style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: MobileScanner(
                    onDetect: (capture) {
                      if (scanned) return;
                      for (final barcode in capture.barcodes) {
                        final String? raw = barcode.rawValue;
                        if (raw != null && raw.isNotEmpty) {
                          scanned = true;
                          String shopName = 'Urban Barber';
                          String reward = 'FREE HAIRCUT';
                          int maxStamps = 5;
                          if (raw.startsWith('LOYAL|NEWCARD|')) {
                            final parts = raw.split('|');
                            if (parts.length >= 5) {
                              shopName = parts[2];
                              reward = parts[3];
                              maxStamps = int.tryParse(parts[4]) ?? 5;
                            }
                          }
                          onAddCard(
                            StampCardModel(
                              id: 'shop_${DateTime.now().millisecondsSinceEpoch}',
                              shopName: shopName,
                              rewardTitle: reward,
                              ruleText: 'Collect $maxStamps · Get ${reward.toLowerCase()}',
                              currentStamps: 1,
                              maxStamps: maxStamps,
                              columnsPerRow: maxStamps <= 5 ? 5 : 6,
                              expiresDate: 'Expires 30 Sep 2026',
                              icon: Icons.storefront_outlined,
                              themeColor: AppTheme.primaryGreen,
                              cardTint: const Color(0xFFF6FAF7),
                              iconBgColor: const Color(0xFFE3EFE8),
                            ),
                          );
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Dodano kartę: $shopName (+1 pieczątka na start)!')),
                          );
                          break;
                        }
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    onAddCard(
                      StampCardModel(
                        id: 'barber_${DateTime.now().millisecondsSinceEpoch}',
                        shopName: 'Urban Barber',
                        rewardTitle: 'FREE HAIRCUT',
                        ruleText: 'Collect 5 · Get free haircut',
                        currentStamps: 1,
                        maxStamps: 5,
                        columnsPerRow: 5,
                        expiresDate: 'Expires 30 Sep 2026',
                        icon: Icons.content_cut,
                        themeColor: AppTheme.primaryGreen,
                        cardTint: const Color(0xFFF6FAF7),
                        iconBgColor: const Color(0xFFE3EFE8),
                      ),
                    );
                    Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.add_card, size: 18),
                  label: const Text('Add Urban Barber card (without camera)'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR COLLECTION',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: AppTheme.primaryGreen,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Good morning, Alex',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: AppTheme.darkText,
                  ),
                ),
              ],
            ),
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: AppTheme.primaryGreen,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  'AM',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My wallet',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: AppTheme.darkText,
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => _showAddCardScannerModal(context),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Row(
                  children: [
                    Icon(Icons.qr_code_scanner, size: 16, color: AppTheme.primaryGreen),
                    SizedBox(width: 5),
                    Text(
                      '+ Add card',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...cards.map((card) => _buildTicketStampCard(context, card)),
      ],
    );
  }

  Widget _buildTicketStampCard(BuildContext context, StampCardModel card) {
    final bool isComplete = card.currentStamps >= card.maxStamps;

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: card.cardTint,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: card.themeColor.withValues(alpha: 0.18), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 14, 14),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: card.iconBgColor, shape: BoxShape.circle),
                    child: Icon(card.icon, color: card.themeColor, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card.shopName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.darkText,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          card.rewardTitle,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8,
                            color: AppTheme.mutedText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _showDeleteModal(context, card),
                    icon: const Icon(Icons.delete_outline, color: AppTheme.mutedText, size: 20),
                  ),
                ],
              ),
            ),
            TicketDivider(
              cutoutColor: AppTheme.backgroundCream,
              lineColor: card.themeColor.withValues(alpha: 0.22),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'STAMP CARD',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.0,
                          color: AppTheme.mutedText,
                        ),
                      ),
                      Text(
                        card.ruleText,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.darkText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  CustomPaint(
                    size: const Size(double.infinity, 1),
                    painter: DashedLinePainter(color: card.themeColor.withValues(alpha: 0.18)),
                  ),
                  const SizedBox(height: 16),
                  _buildStampGrid(card),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(fontSize: 12, color: AppTheme.mutedText),
                          children: [
                            TextSpan(
                              text: '${card.currentStamps}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                                color: AppTheme.darkText,
                              ),
                            ),
                            TextSpan(text: ' / ${card.maxStamps} stamps'),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.04),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          card.expiresDate,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.mutedText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isComplete) ...[
              CustomPaint(
                size: const Size(double.infinity, 1),
                painter: DashedLinePainter(color: card.themeColor.withValues(alpha: 0.25)),
              ),
              Container(
                padding: const EdgeInsets.all(18),
                color: card.iconBgColor.withValues(alpha: 0.45),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.lock_open_outlined, size: 15, color: card.themeColor),
                        const SizedBox(width: 6),
                        Text(
                          'Card complete — collect to earn again',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: card.themeColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentCoral,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: () => _showRewardModal(context, card),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Collect the reward',
                              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.chevron_right, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStampGrid(StampCardModel card) {
    final int rows = (card.maxStamps / card.columnsPerRow).ceil();
    return Column(
      children: List.generate(rows, (r) {
        return Padding(
          padding: EdgeInsets.only(bottom: r < rows - 1 ? 10 : 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(card.columnsPerRow, (c) {
              final int index = r * card.columnsPerRow + c;
              if (index >= card.maxStamps) {
                return const SizedBox(width: 44, height: 44);
              }
              final bool filled = index < card.currentStamps;
              final double circleSize = card.columnsPerRow == 6 ? 42 : 48;

              if (filled) {
                return Container(
                  width: circleSize,
                  height: circleSize,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: card.themeColor.withValues(alpha: 0.45),
                      width: 1.2,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: card.themeColor.withValues(alpha: 0.75),
                        width: 1.4,
                      ),
                    ),
                    child: Center(
                      child: Icon(card.icon, size: circleSize * 0.42, color: card.themeColor),
                    ),
                  ),
                );
              } else {
                return CustomPaint(
                  painter: DashedCirclePainter(color: AppTheme.mutedText.withValues(alpha: 0.35)),
                  child: SizedBox(
                    width: circleSize,
                    height: circleSize,
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.mutedText.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ),
                );
              }
            }),
          ),
        );
      }),
    );
  }
}

