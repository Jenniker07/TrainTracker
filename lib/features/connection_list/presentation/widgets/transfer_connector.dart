import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';

/// The footpath/wait between two transit legs, shown as a compact
/// dashed connector rather than a full leg card.
class TransferConnector extends StatelessWidget {
  const TransferConnector({
    super.key,
    required this.durationSeconds,
    this.fromTrack,
    this.toTrack,
  });

  final int durationSeconds;
  final String? fromTrack;
  final String? toTrack;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final minutes = (durationSeconds / 60).round();
    final trackInfo = (fromTrack != null && toTrack != null)
        ? ' · Fussweg Gleis $fromTrack → $toTrack'
        : '';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 4,
              child: CustomPaint(
                painter: _DashedLinePainter(color: colors.text3),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  'Umsteigen · $minutes min$trackInfo',
                  style: TextStyle(fontSize: 12.5, color: colors.text2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.width
      ..strokeCap = StrokeCap.round;
    const dashHeight = 4.0;
    const gap = 4.0;
    var y = 0.0;
    while (y < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, y),
        Offset(size.width / 2, (y + dashHeight).clamp(0, size.height)),
        paint,
      );
      y += dashHeight + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
