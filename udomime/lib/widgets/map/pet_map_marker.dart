import 'package:flutter/material.dart';

import 'package:udomime/consts/app_colors.dart';
import 'package:udomime/widgets/subtitle_text.dart';

class PetMapMarker extends StatelessWidget {
  const PetMapMarker({
    super.key,
    required this.petName,
    required this.isSelected,
    required this.onTap,
  });

  final String petName;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Transform.scale(
        scale: isSelected ? 1.12 : 1.0,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 48,
              height: 48,
              child: CustomPaint(
                painter: PawPinPainter(
                  fillColor: isSelected
                      ? AppColors.orangeAccent
                      : AppColors.primaryGreen,
                  borderColor: AppColors.ink,
                  padColor: AppColors.cardWhite,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 1.5,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.surfacePeachSoft
                    : AppColors.cardWhite,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.ink,
                  width: 1.5,
                ),
              ),
              child: SubtitleTextWidget(
                petName,
                fontSize: 10,
                color: AppColors.ink,
                fontWeight: FontWeight.w700,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PawPinPainter extends CustomPainter {
  const PawPinPainter({
    required this.fillColor,
    required this.borderColor,
    required this.padColor,
  });

  final Color fillColor;
  final Color borderColor;
  final Color padColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final badgeCenter = Offset(w * 0.5, h * 0.52);
    final badgeRadius = w * 0.38;

    canvas.drawCircle(
      badgeCenter + const Offset(2.5, 2.5),
      badgeRadius,
      Paint()..color = borderColor,
    );

    canvas.drawCircle(
      badgeCenter,
      badgeRadius,
      Paint()..color = fillColor,
    );

    canvas.drawCircle(
      badgeCenter,
      badgeRadius,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );

    final pawPaint = Paint()..color = padColor;
    final pawOutline = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final mainPadRect = Rect.fromCenter(
      center: Offset(w * 0.5, h * 0.58),
      width: w * 0.28,
      height: h * 0.21,
    );
    canvas.drawOval(mainPadRect, pawPaint);
    canvas.drawOval(mainPadRect, pawOutline);

    final toes = [
      Offset(w * 0.35, h * 0.43),
      Offset(w * 0.50, h * 0.38),
      Offset(w * 0.65, h * 0.43),
    ];

    for (final toe in toes) {
      canvas.drawCircle(toe, w * 0.075, pawPaint);
      canvas.drawCircle(toe, w * 0.075, pawOutline);
    }
  }

  @override
  bool shouldRepaint(covariant PawPinPainter oldDelegate) {
    return oldDelegate.fillColor != fillColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.padColor != padColor;
  }
}
