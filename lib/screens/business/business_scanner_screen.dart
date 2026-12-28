import '../../widgets/scanner_reticle_painter.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/scanner_reticle_painter.dart';

class BusinessScannerScreen extends StatefulWidget {
  final void Function(String customerName, String cardId, int newStampCount, int maxStamps)
  onStampAdded;
  final void Function(String customerName, String cardId) onRewardGranted;

  const BusinessScannerScreen({
    super.key,
    required this.onStampAdded,
    required this.onRewardGranted,
  });

  @override
  State<BusinessScannerScreen> createState() => _BusinessScannerScreenState();
}

class _BusinessScannerScreenState extends State<BusinessScannerScreen> {
  bool customerScanned = false;
  String scannedCustomerName = 'Alex Morgan';
  String scannedCardId = 'northstar';
  String scannedShopName = 'Northstar Coffee';
  String scannedCodeToken = '483921';
  int customerStamps = 8;
  int customerMaxStamps = 10;
  String? statusBannerTitle;
  String? statusBannerSubtitle;

  void _processRawQrString(String raw) {
    if (customerScanned) return;

    // Obsługa naszego protokołu: LOYAL|STAMP/REWARD|Name|cardId|shopName|stamps|maxStamps|token
    if (raw.startsWith('LOYAL|')) {
      final parts = raw.split('|');
      if (parts.length >= 8) {
        setState(() {
          customerScanned = true;
          scannedCustomerName = parts[2];
          scannedCardId = parts[3];
          scannedShopName = parts[4];
          customerStamps = int.tryParse(parts[5]) ?? 8;
          customerMaxStamps = int.tryParse(parts[6]) ?? 10;
          scannedCodeToken = parts[7];
          statusBannerTitle = 'QR Code verified (#$scannedCodeToken)';
          statusBannerSubtitle = 'Card: $scannedShopName';
        });
        return;
      }
    }

    // Obsługa dowolnego innego kodu QR
    setState(() {
      customerScanned = true;
      scannedCustomerName = 'Alex Morgan';
      scannedCardId = 'northstar';
      scannedShopName = 'Northstar Coffee';
      scannedCodeToken = raw.length > 8 ? raw.substring(0, 8) : raw;
      statusBannerTitle = 'QR captured ($scannedCodeToken)';
      statusBannerSubtitle = 'Ready to add stamp or apply discount.';
    });
  }

  void _showManualCodeDialog() {
    final TextEditingController codeCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enter 6-digit code'),
        content: TextField(
          controller: codeCtrl,
          keyboardType: TextInputType.number,
          maxLength: 6,
          decoration: const InputDecoration(hintText: 'e.g. 483921'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final code = codeCtrl.text.trim().isEmpty ? '483921' : codeCtrl.text.trim();
              Navigator.pop(ctx);
              _processRawQrString('LOYAL|STAMP|Alex Morgan|northstar|Northstar Coffee|8|10|$code');
            },
            child: const Text('Verify code'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isCollectionComplete = customerStamps >= customerMaxStamps;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
      children: [
        const Text(
          'CUSTOMER CHECKOUT',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: AppTheme.primaryGreen,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Scan customer QR code',
          style: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: AppTheme.darkText,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "Point the camera at the second phone's QR code.",
          style: TextStyle(fontSize: 13, color: AppTheme.mutedText),
        ),
        const SizedBox(height: 16),

        // WIZJER PRAWDZIWEJ KAMERY (MobileScanner) Z CELOWNIKIEM
        Container(
          height: 300,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: const Color(0xFF102119),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (!customerScanned)
                  MobileScanner(
                    onDetect: (capture) {
                      for (final barcode in capture.barcodes) {
                        final String? raw = barcode.rawValue;
                        if (raw != null && raw.isNotEmpty) {
                          _processRawQrString(raw);
                          break;
                        }
                      }
                    },
                  ),
                Container(
                  color: Colors.black.withValues(alpha: customerScanned ? 0.65 : 0.25),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.45),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.circle, size: 8, color: Color(0xFF4ADE80)),
                                const SizedBox(width: 6),
                                Text(
                                  customerScanned ? 'QR Locked' : 'Live Camera Active',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton.icon(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.black.withValues(alpha: 0.45),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            ),
                            onPressed: _showManualCodeDialog,
                            icon: const Icon(Icons.dialpad, size: 14),
                            label: const Text('Enter 6-digit code', style: TextStyle(fontSize: 11)),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 170,
                      height: 150,
                      child: CustomPaint(
                        painter: ScannerReticlePainter(
                          cornerColor: customerScanned ? const Color(0xFF6EE7B7) : Colors.white,
                          showLaser: !customerScanned,
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      color: Colors.black.withValues(alpha: 0.45),
                      child: Text(
                        customerScanned
                            ? 'Code #$scannedCodeToken captured from $scannedCustomerName'
                            : 'Hold steady over the customer QR code — scans automatically',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 11, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        if (!customerScanned)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppTheme.borderLight),
            ),
            child: Column(
              children: [
                const Text(
                  'Waiting for a QR scan...',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.darkText,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Scan the QR code from the second phone or click below to test without a camera.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
                ),
                const SizedBox(height: 14),
                OutlinedButton(
                  onPressed: () {
                    _processRawQrString(
                      'LOYAL|STAMP|Alex Morgan|northstar|Northstar Coffee|8|10|483921',
                    );
                  },
                  child: const Text(
                    'Simulate scan',
                    style: TextStyle(color: AppTheme.darkText, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          )
        else
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppTheme.borderLight),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: AppTheme.softCoralBg,
                      child: Text(
                        scannedCustomerName.substring(0, 2).toUpperCase(),
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                          color: AppTheme.accentCoral,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CUSTOMER VERIFIED VIA QR',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            scannedCustomerName,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.darkText,
                            ),
                          ),
                          Text(
                            '$scannedShopName · Token #$scannedCodeToken',
                            style: const TextStyle(fontSize: 11, color: AppTheme.mutedText),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppTheme.softGreenBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.check, size: 12, color: AppTheme.primaryGreen),
                          SizedBox(width: 4),
                          Text(
                            'Verified',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 26),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Current progress',
                      style: TextStyle(fontSize: 12, color: AppTheme.mutedText),
                    ),
                    Text(
                      '$customerStamps of $customerMaxStamps stamps',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.darkText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: List.generate(customerMaxStamps, (index) {
                    final bool active = index < customerStamps;
                    return Expanded(
                      child: Container(
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: active ? AppTheme.accentCoral : AppTheme.borderLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 14),
                if (statusBannerTitle != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.softGreenBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: AppTheme.primaryGreen, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                statusBannerTitle!,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                              Text(
                                statusBannerSubtitle ?? '',
                                style: const TextStyle(fontSize: 11.5, color: AppTheme.mutedText),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      isCollectionComplete ? const Color(0xFF9CAFA6) : AppTheme.primaryGreen,
                      disabledBackgroundColor: const Color(0xFF9CAFA6),
                      disabledForegroundColor: Colors.white,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: isCollectionComplete
                        ? null
                        : () {
                      setState(() {
                        customerStamps++;
                        statusBannerTitle = 'Stamp added (+1)';
                        statusBannerSubtitle =
                        'Analytics updated & synced with customer phone.';
                      });
                      widget.onStampAdded(
                        scannedCustomerName,
                        scannedCardId,
                        customerStamps,
                        customerMaxStamps,
                      );
                    },
                    icon: Icon(isCollectionComplete ? Icons.check : Icons.add, size: 18),
                    label: Text(
                      isCollectionComplete ? 'Collection complete' : 'Add Stamp',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      side: const BorderSide(color: AppTheme.borderLight),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: isCollectionComplete
                        ? () {
                      setState(() {
                        customerStamps = 0;
                        statusBannerTitle = 'Reward granted & stamps reset';
                        statusBannerSubtitle =
                        'Rewards counter incremented in Business Analytics.';
                      });
                      widget.onRewardGranted(scannedCustomerName, scannedCardId);
                    }
                        : null,
                    icon: const Icon(Icons.local_offer_outlined, size: 16),
                    label: const Text(
                      'Apply Discount (Redeem Reward)',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: () {
                      setState(() {
                        customerScanned = false;
                        statusBannerTitle = null;
                      });
                    },
                    child: const Text(
                      'Scan another customer',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
