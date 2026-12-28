import 'package:provider/provider.dart';
import '../../providers/loyalty_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../models/activity_log_item.dart';

class BusinessAnalyticsScreen extends StatelessWidget {
  
  
  
  
  
  final VoidCallback onOpenScanner;

  const BusinessAnalyticsScreen({
    super.key,
    required this.onOpenScanner,
  });

  void _showShopCardQrModal(BuildContext context) {
    const String shopQrData = 'LOYAL|NEWCARD|Northstar Roastery|FREE ESPRESSO|6';
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'NEW CARD QR CODE',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                  color: AppTheme.primaryGreen,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Northstar Roastery',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              const Text(
                'Scan this QR code on the MEMBER phone (Wallet -> + Add card) to issue a new loyalty card.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
              ),
              const SizedBox(height: 16),
              QrImageView(
                data: shopQrData,
                version: QrVersions.auto,
                size: 190,
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Done'),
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
    final provider = context.watch<LoyaltyProvider>();
    final totalStamps = provider.totalStampsGiven;
    final uniqueCustomers = provider.uniqueCustomers;
    final rewardsRedeemed = provider.totalRewardsRedeemed;
    final activeCardsCount = provider.walletCards.length;
    final activityLogs = provider.activityLogs;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
      children: [
        const Text(
          'BUSINESS OVERVIEW · V1.0',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: AppTheme.primaryGreen,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Good morning, Maya',
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: AppTheme.darkText,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Live statistics updated directly from QR scans.',
          style: TextStyle(fontSize: 13, color: AppTheme.mutedText),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: AppTheme.borderLight),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => _showShopCardQrModal(context),
                icon: const Icon(Icons.qr_code, size: 18, color: AppTheme.primaryGreen),
                label: const Text(
                  'Shop QR',
                  style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.darkText),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: onOpenScanner,
                icon: const Icon(Icons.qr_code_scanner, size: 18),
                label: const Text('Scan customer', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // UPROSZCZONY GRID STATYSTYK (2x2) ZGODNY Z DOKUMENTACJĄ V1.0
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.15,
          children: [
            _buildGridStatCard(
              icon: Icons.approval_outlined,
              iconBg: AppTheme.softGreenBg,
              iconColor: AppTheme.primaryGreen,
              label: 'Stamps given',
              value: '$totalStamps',
            ),
            _buildGridStatCard(
              icon: Icons.people_outline,
              iconBg: AppTheme.softCoralBg,
              iconColor: AppTheme.accentCoral,
              label: 'Unique customers',
              value: '$uniqueCustomers',
            ),
            _buildGridStatCard(
              icon: Icons.card_giftcard,
              iconBg: AppTheme.softGoldBg,
              iconColor: AppTheme.accentGold,
              label: 'Rewards redeemed',
              value: '$rewardsRedeemed',
            ),
            _buildGridStatCard(
              icon: Icons.credit_card,
              iconBg: AppTheme.softPurpleBg,
              iconColor: AppTheme.accentPurple,
              label: 'Active cards',
              value: '$activeCardsCount',
            ),
          ],
        ),
        const SizedBox(height: 18),

        // REALNY LOG AKTYWNOŚCI ZESKANOWANYCH KODÓW QR
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.borderLight),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Recent scan activity',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 2),
              const Text(
                'Real-time updates when you scan a customer QR',
                style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
              ),
              const SizedBox(height: 14),
              ...activityLogs.take(6).map(
                    (log) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 19,
                        backgroundColor: log.bgColor,
                        child: Text(
                          log.initials,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: log.textColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              log.customerName,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.darkText,
                              ),
                            ),
                            Text(
                              log.actionText,
                              style: const TextStyle(fontSize: 12, color: AppTheme.mutedText),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        log.timeLabel,
                        style: const TextStyle(fontSize: 11, color: AppTheme.mutedText),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGridStatCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.mutedText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

