import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/config/app_color.dart';
import 'package:flutter_application_2/controller/qibla_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class QiblaPage extends StatelessWidget {
  const QiblaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final QiblaController controller = Get.put(QiblaController());

    return Container(
      color: AppColor.darkBg,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Arah Kiblat',
                style: GoogleFonts.poppins(
                  color: AppColor.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Compass
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return _buildLoading();
                }
                if (controller.errorMessage.value.isNotEmpty) {
                  return _buildError(controller);
                }
                return _buildCompass(controller);
              }),
            ),
            // Info section
            Obx(() => _buildInfoSection(controller)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              color: AppColor.gold,
              strokeWidth: 3,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Mendeteksi lokasi...',
            style: GoogleFonts.poppins(
              color: AppColor.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(QiblaController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.location_off_rounded,
              color: AppColor.error,
              size: 60,
            ),
            const SizedBox(height: 20),
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: AppColor.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => controller.retry(),
              icon: const Icon(Icons.refresh_rounded),
              label: Text(
                'Coba Lagi',
                style: GoogleFonts.poppins(),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primary,
                foregroundColor: AppColor.gold,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompass(QiblaController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Facing Qibla indicator
            Obx(() => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: controller.isFacingQibla
                    ? AppColor.success.withOpacity(0.2)
                    : AppColor.surfaceCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: controller.isFacingQibla
                      ? AppColor.success
                      : AppColor.primaryLight.withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    controller.isFacingQibla
                        ? Icons.check_circle_rounded
                        : Icons.compass_calibration_rounded,
                    color: controller.isFacingQibla
                        ? AppColor.success
                        : AppColor.textMuted,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    controller.isFacingQibla
                        ? 'Anda Menghadap Kiblat!'
                        : 'Putar perangkat ke arah panah',
                    style: GoogleFonts.poppins(
                      color: controller.isFacingQibla
                          ? AppColor.success
                          : AppColor.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 24),
            // Compass widget
            Obx(() => SizedBox(
              width: 280,
              height: 280,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer glow
                  Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: controller.isFacingQibla
                              ? AppColor.success.withOpacity(0.3)
                              : AppColor.primary.withOpacity(0.3),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                  // Compass dial - rotates with device heading
                  Transform.rotate(
                    angle: -controller.compassHeading.value * (pi / 180),
                    child: CustomPaint(
                      size: const Size(260, 260),
                      painter: CompassPainter(
                        qiblaAngle: controller.qiblaBearing.value,
                        isFacingQibla: controller.isFacingQibla,
                      ),
                    ),
                  ),
                  // Center circle
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColor.primaryGradient,
                      border: Border.all(
                        color: AppColor.gold.withOpacity(0.5),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.primary.withOpacity(0.5),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.mosque_rounded,
                      color: AppColor.gold,
                      size: 28,
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 20),
            // Degree text
            Obx(() => Text(
              '${controller.qiblaFromNorth.toStringAsFixed(1)}°',
              style: GoogleFonts.poppins(
                color: AppColor.gold,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            )),
            Text(
              'dari posisi Anda',
              style: GoogleFonts.poppins(
                color: AppColor.textMuted,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 600.ms);
  }

  Widget _buildInfoSection(QiblaController controller) {
    if (controller.isLoading.value || controller.errorMessage.value.isNotEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColor.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColor.primaryLight.withOpacity(0.2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildInfoItem(
              Icons.location_on_rounded,
              '${controller.latitude.value.toStringAsFixed(4)}, ${controller.longitude.value.toStringAsFixed(4)}',
              'Lokasi Anda',
            ),
            Container(
              height: 40,
              width: 1,
              color: AppColor.primaryLight.withOpacity(0.2),
            ),
            _buildInfoItem(
              Icons.straighten_rounded,
              '${controller.distanceToKaaba.toStringAsFixed(0)} km',
              'Jarak ke Ka\'bah',
            ),
          ],
        ),
      ),
    ).animate(delay: 300.ms).fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildInfoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColor.gold, size: 18),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.poppins(
            color: AppColor.textPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: AppColor.textMuted,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class CompassPainter extends CustomPainter {
  final double qiblaAngle;
  final bool isFacingQibla;

  CompassPainter({required this.qiblaAngle, required this.isFacingQibla});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Outer ring
    final outerRingPaint = Paint()
      ..color = AppColor.surfaceLight
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, outerRingPaint);

    // Border
    final borderPaint = Paint()
      ..color = AppColor.primaryLight.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, radius, borderPaint);

    // Inner ring
    final innerRingPaint = Paint()
      ..color = AppColor.surface
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius * 0.85, innerRingPaint);

    // Degree marks
    for (int i = 0; i < 360; i += 5) {
      final angle = i * pi / 180;
      final isCardinal = i % 90 == 0;
      final isMajor = i % 30 == 0;

      final startRadius = isCardinal ? radius * 0.7 : (isMajor ? radius * 0.75 : radius * 0.82);
      final endRadius = radius * 0.85;

      final start = Offset(
        center.dx + startRadius * cos(angle - pi / 2),
        center.dy + startRadius * sin(angle - pi / 2),
      );
      final end = Offset(
        center.dx + endRadius * cos(angle - pi / 2),
        center.dy + endRadius * sin(angle - pi / 2),
      );

      final markPaint = Paint()
        ..color = isCardinal
            ? AppColor.gold
            : (isMajor ? AppColor.textSecondary : AppColor.textMuted.withOpacity(0.4))
        ..strokeWidth = isCardinal ? 2.5 : (isMajor ? 1.5 : 0.8);

      canvas.drawLine(start, end, markPaint);
    }

    // Cardinal direction labels
    final directions = {'N': 0.0, 'E': 90.0, 'S': 180.0, 'W': 270.0};
    directions.forEach((label, angle) {
      final radAngle = angle * pi / 180;
      final textOffset = Offset(
        center.dx + radius * 0.62 * cos(radAngle - pi / 2),
        center.dy + radius * 0.62 * sin(radAngle - pi / 2),
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: label == 'N' ? AppColor.gold : AppColor.textSecondary,
            fontSize: label == 'N' ? 18 : 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(
          textOffset.dx - textPainter.width / 2,
          textOffset.dy - textPainter.height / 2,
        ),
      );
    });

    // Qibla arrow
    final qiblaRad = qiblaAngle * pi / 180 - pi / 2;
    final arrowLength = radius * 0.45;
    final arrowTip = Offset(
      center.dx + arrowLength * cos(qiblaRad),
      center.dy + arrowLength * sin(qiblaRad),
    );

    // Arrow line
    final arrowPaint = Paint()
      ..color = isFacingQibla ? AppColor.success : AppColor.gold
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(center, arrowTip, arrowPaint);

    // Arrow head
    final arrowHeadPaint = Paint()
      ..color = isFacingQibla ? AppColor.success : AppColor.gold
      ..style = PaintingStyle.fill;

    final headLength = 14.0;
    final headAngle = 0.4;

    final path = Path()
      ..moveTo(arrowTip.dx, arrowTip.dy)
      ..lineTo(
        arrowTip.dx - headLength * cos(qiblaRad - headAngle),
        arrowTip.dy - headLength * sin(qiblaRad - headAngle),
      )
      ..lineTo(
        arrowTip.dx - headLength * cos(qiblaRad + headAngle),
        arrowTip.dy - headLength * sin(qiblaRad + headAngle),
      )
      ..close();

    canvas.drawPath(path, arrowHeadPaint);

    // Qibla label at arrow tip
    final labelOffset = Offset(
      center.dx + (arrowLength + 22) * cos(qiblaRad),
      center.dy + (arrowLength + 22) * sin(qiblaRad),
    );

    final labelPainter = TextPainter(
      text: TextSpan(
        text: '🕋',
        style: const TextStyle(fontSize: 20),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    labelPainter.paint(
      canvas,
      Offset(
        labelOffset.dx - labelPainter.width / 2,
        labelOffset.dy - labelPainter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CompassPainter oldDelegate) {
    return oldDelegate.qiblaAngle != qiblaAngle ||
        oldDelegate.isFacingQibla != isFacingQibla;
  }
}
