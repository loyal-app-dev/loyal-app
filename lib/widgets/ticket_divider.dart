import 'package:flutter/material.dart';

class TicketDivider extends StatelessWidget {
  final Color cutoutColor;
  final Color lineColor;

  const TicketDivider({
    super.key,
    required this.cutoutColor,
    required this.lineColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 18,
      child: Row(
        children: [
          Container(
            width: 9,
            height: 18,
            decoration: BoxDecoration(
              color: cutoutColor,
              borderRadius: const BorderRadius.horizontal(right: Radius.circular(18)),
            ),
          ),
          Expanded(
            child: CustomPaint(
              size: const Size(double.infinity, 1),
              painter: DashedLinePainter(color: lineColor),
            ),
          ),
          Container(
            width: 9,
            height: 18,
            decoration: BoxDecoration(
              color: cutoutColor,
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(18)),
            ),
          ),
        ],
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 1.2;
    double startX = 4;
    while (startX < size.width - 4) {
      canvas.drawLine(
        Offset(startX, size.height / 2),
        Offset(startX + 4, size.height / 2),
        paint,
      );
      startX += 8;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
