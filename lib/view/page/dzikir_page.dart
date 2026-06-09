import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_2/config/app_color.dart';
import 'package:flutter_application_2/controller/dzikir_controller.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DzikirPage extends StatelessWidget {
  const DzikirPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DzikirController controller = Get.put(DzikirController());

    return Container(
      color: AppColor.darkBg,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                children: [
                  const Icon(Icons.touch_app_rounded, color: AppColor.gold, size: 26),
                  const SizedBox(width: 12),
                  Text(
                    'Dzikir & Tasbih',
                    style: GoogleFonts.poppins(
                      color: AppColor.textPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms),
            const SizedBox(height: 12),
            // Dzikir selector
            _buildDzikirSelector(controller),
            const SizedBox(height: 12),
            // Current dzikir info
            Obx(() => _buildCurrentDzikirInfo(controller)),
            // Counter
            Expanded(
              child: _buildCounter(controller),
            ),
            // Controls
            _buildControls(controller),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDzikirSelector(DzikirController controller) {
    return SizedBox(
      height: 42,
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: controller.dzikirList.length,
        itemBuilder: (context, index) {
          bool isSelected = controller.selectedIndex.value == index;
          return GestureDetector(
            onTap: () => controller.selectDzikir(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColor.primaryGradient : null,
                color: isSelected ? null : AppColor.surfaceCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? AppColor.gold.withOpacity(0.5)
                      : AppColor.primaryLight.withOpacity(0.2),
                ),
              ),
              child: Center(
                child: Text(
                  controller.dzikirList[index].latin,
                  style: GoogleFonts.poppins(
                    color: isSelected ? AppColor.gold : AppColor.textMuted,
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            ),
          );
        },
      )),
    ).animate(delay: 200.ms).fadeIn(duration: 400.ms);
  }

  Widget _buildCurrentDzikirInfo(DzikirController controller) {
    final dzikir = controller.currentDzikir;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColor.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColor.primaryLight.withOpacity(0.15),
          ),
        ),
        child: Column(
          children: [
            Text(
              dzikir.arabic,
              textAlign: TextAlign.center,
              style: GoogleFonts.amiri(
                color: AppColor.gold,
                fontSize: 28,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              dzikir.arti,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: AppColor.textSecondary,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounter(DzikirController controller) {
    return Center(
      child: Obx(() {
        final dzikir = controller.currentDzikir;
        return GestureDetector(
          onTap: () {
            controller.increment();
            HapticFeedback.lightImpact();
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Progress ring
              SizedBox(
                width: 220,
                height: 220,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 220,
                      height: 220,
                      child: CircularProgressIndicator(
                        value: 1,
                        strokeWidth: 6,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColor.surfaceLight,
                        ),
                      ),
                    ),
                    // Progress circle
                    SizedBox(
                      width: 220,
                      height: 220,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: controller.progress),
                        duration: const Duration(milliseconds: 300),
                        builder: (context, value, _) {
                          return CircularProgressIndicator(
                            value: value,
                            strokeWidth: 6,
                            strokeCap: StrokeCap.round,
                            backgroundColor: Colors.transparent,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              controller.isTargetReached
                                  ? AppColor.success
                                  : AppColor.gold,
                            ),
                          );
                        },
                      ),
                    ),
                    // Inner tap area
                    Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1C3020), Color(0xFF142216)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(
                          color: controller.isTargetReached
                              ? AppColor.success.withOpacity(0.5)
                              : AppColor.primaryLight.withOpacity(0.3),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (controller.isTargetReached
                                    ? AppColor.success
                                    : AppColor.primary)
                                .withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${controller.count.value}',
                            style: GoogleFonts.poppins(
                              color: controller.isTargetReached
                                  ? AppColor.success
                                  : AppColor.gold,
                              fontSize: 52,
                              fontWeight: FontWeight.bold,
                              height: 1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'dari ${dzikir.target}',
                            style: GoogleFonts.poppins(
                              color: AppColor.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Ketuk untuk menghitung',
                style: GoogleFonts.poppins(
                  color: AppColor.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      }),
    ).animate(delay: 400.ms).fadeIn(duration: 500.ms).scale(
          begin: const Offset(0.9, 0.9),
          end: const Offset(1, 1),
          duration: 500.ms,
          curve: Curves.easeOutBack,
        );
  }

  Widget _buildControls(DzikirController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Reset button
          GestureDetector(
            onTap: () {
              controller.reset();
              HapticFeedback.mediumImpact();
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColor.surfaceCard,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColor.error.withOpacity(0.3),
                ),
              ),
              child: const Icon(
                Icons.refresh_rounded,
                color: AppColor.error,
                size: 26,
              ),
            ),
          ),
          // Total counter
          Obx(() => Column(
            children: [
              Text(
                'Total',
                style: GoogleFonts.poppins(
                  color: AppColor.textMuted,
                  fontSize: 11,
                ),
              ),
              Text(
                '${controller.totalCount.value}',
                style: GoogleFonts.poppins(
                  color: AppColor.textSecondary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )),
        ],
      ),
    ).animate(delay: 600.ms).fadeIn(duration: 400.ms);
  }
}
