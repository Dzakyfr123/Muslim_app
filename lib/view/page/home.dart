import 'package:flutter/material.dart';
import 'package:flutter_application_2/config/app_color.dart';
import 'package:flutter_application_2/controller/prayer_controller.dart';
import 'package:flutter_application_2/view/widget/menu_card.dart';
import 'package:flutter_application_2/view/widget/prayer_card.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final PrayerController prayerController = Get.find<PrayerController>();

    return Container(
      color: AppColor.darkBg,
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(prayerController),
              const SizedBox(height: 20),
              // Next prayer card
              _buildNextPrayerCard(prayerController),
              const SizedBox(height: 24),
              // Menu grid
              _buildMenuSection(context),
              const SizedBox(height: 24),
              // Today's prayer times
              _buildPrayerTimesSection(prayerController),
              const SizedBox(height: 24),
              // Daily verse
              _buildDailyVerse(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(PrayerController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.primary.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ٱلسَّلَامُ عَلَيْكُمْ',
                    style: GoogleFonts.amiri(
                      fontSize: 22,
                      color: AppColor.gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    controller.getGreeting(),
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: AppColor.textSecondary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.mosque_rounded,
                  color: AppColor.gold,
                  size: 28,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.1, end: 0);
  }

  Widget _buildNextPrayerCard(PrayerController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Obx(() => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColor.gold.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColor.primary.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sholat Berikutnya',
                      style: GoogleFonts.poppins(
                        color: AppColor.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      controller.nextPrayer.value,
                      style: GoogleFonts.poppins(
                        color: AppColor.gold,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      controller.nextPrayerTime.value,
                      style: GoogleFonts.poppins(
                        color: AppColor.textPrimary,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.gold.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '- ${controller.countdown.value}',
                        style: GoogleFonts.poppins(
                          color: AppColor.gold,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      )),
    ).animate(delay: 200.ms).fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _buildMenuSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Menu Utama',
            style: GoogleFonts.poppins(
              color: AppColor.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.95,
            children: [
              MenuCard(
                icon: Icons.menu_book_rounded,
                label: 'Al-Quran',
                onTap: () => _navigateToTab(context, 1),
              ),
              MenuCard(
                icon: Icons.explore_rounded,
                label: 'Arah Kiblat',
                onTap: () => _navigateToTab(context, 2),
              ),
              MenuCard(
                icon: Icons.access_time_rounded,
                label: 'Jadwal\nSholat',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PrayerTimePage(),
                    ),
                  );
                },
              ),
              MenuCard(
                icon: Icons.touch_app_rounded,
                label: 'Dzikir',
                onTap: () => _navigateToTab(context, 3),
              ),
              MenuCard(
                icon: Icons.auto_awesome,
                label: 'Asmaul\nHusna',
                onTap: () => _navigateToTab(context, 4),
              ),
              MenuCard(
                icon: Icons.favorite_rounded,
                label: 'Doa\nHarian',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    ).animate(delay: 400.ms).fadeIn(duration: 500.ms);
  }

  void _navigateToTab(BuildContext context, int index) {
    // Find the DashboardPage state and switch tab
    final dashboardState = context.findAncestorStateOfType<State>();
    if (dashboardState != null && dashboardState.mounted) {
      // Use GetX navigation to switch tabs
      final scaffold = context.findAncestorWidgetOfExactType<Scaffold>();
      if (scaffold != null) {
        // Navigate using parent dashboard
      }
    }
  }

  Widget _buildPrayerTimesSection(PrayerController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Jadwal Sholat Hari Ini',
                style: GoogleFonts.poppins(
                  color: AppColor.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Obx(() => Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.surfaceCard,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  controller.isLoading.value ? '...' : 'Jakarta',
                  style: GoogleFonts.poppins(
                    color: AppColor.textMuted,
                    fontSize: 11,
                  ),
                ),
              )),
            ],
          ),
          const SizedBox(height: 14),
          Obx(() {
            if (controller.isLoading.value) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(
                    color: AppColor.gold,
                    strokeWidth: 2,
                  ),
                ),
              );
            }
            return Column(
              children: controller.prayerTimes.entries.map((entry) {
                bool isNext = entry.key == controller.nextPrayer.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: PrayerCard(
                    name: entry.key,
                    time: entry.value,
                    emoji: controller.prayerIcons[entry.key] ?? '🕐',
                    isNext: isNext,
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    ).animate(delay: 600.ms).fadeIn(duration: 500.ms);
  }

  Widget _buildDailyVerse() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1C3020), Color(0xFF142216)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColor.gold.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                const Icon(Icons.format_quote_rounded, color: AppColor.gold, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Ayat Hari Ini',
                  style: GoogleFonts.poppins(
                    color: AppColor.gold,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'إِنَّ مَعَ ٱلْعُسْرِ يُسْرًا',
              textAlign: TextAlign.center,
              style: GoogleFonts.amiri(
                color: AppColor.gold,
                fontSize: 28,
                height: 1.8,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '"Sesungguhnya bersama kesulitan ada kemudahan."',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: AppColor.textPrimary,
                fontSize: 14,
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'QS. Al-Insyirah: 6',
              style: GoogleFonts.poppins(
                color: AppColor.textMuted,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    ).animate(delay: 800.ms).fadeIn(duration: 500.ms);
  }
}

// Import for the prayer time page navigation from home menu
class PrayerTimePage extends StatelessWidget {
  const PrayerTimePage({super.key});

  @override
  Widget build(BuildContext context) {
    final PrayerController controller = Get.find<PrayerController>();
    return Scaffold(
      backgroundColor: AppColor.darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Jadwal Sholat',
          style: GoogleFonts.poppins(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: AppColor.gold),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Date & Location
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColor.primaryGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(Icons.location_on_rounded, color: AppColor.gold, size: 28),
                  const SizedBox(height: 8),
                  Text(
                    'Jakarta, Indonesia',
                    style: GoogleFonts.poppins(
                      color: AppColor.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(() => Text(
                    controller.currentDate.value,
                    style: GoogleFonts.poppins(
                      color: AppColor.textSecondary,
                      fontSize: 13,
                    ),
                  )),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Countdown
            Obx(() => Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColor.surfaceCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColor.gold.withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${controller.nextPrayer.value} dalam ',
                    style: GoogleFonts.poppins(
                      color: AppColor.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    controller.countdown.value,
                    style: GoogleFonts.poppins(
                      color: AppColor.gold,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 20),
            // Prayer times list
            Expanded(
              child: Obx(() => ListView(
                children: controller.prayerTimes.entries.map((entry) {
                  bool isNext = entry.key == controller.nextPrayer.value;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: PrayerCard(
                      name: entry.key,
                      time: entry.value,
                      emoji: controller.prayerIcons[entry.key] ?? '🕐',
                      isNext: isNext,
                    ),
                  );
                }).toList(),
              )),
            ),
          ],
        ),
      ),
    );
  }
}
