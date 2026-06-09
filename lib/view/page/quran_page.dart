import 'package:flutter/material.dart';
import 'package:flutter_application_2/config/app_color.dart';
import 'package:flutter_application_2/controller/quran_controller.dart';
import 'package:flutter_application_2/view/widget/surah_tile.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    final QuranController controller = Get.put(QuranController());

    return Container(
      color: AppColor.darkBg,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            _buildHeader(),
            const SizedBox(height: 16),
            // Search bar
            _buildSearchBar(controller),
            const SizedBox(height: 16),
            // Surah list
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return _buildLoading();
                }
                if (controller.errorMessage.value.isNotEmpty) {
                  return _buildError(controller);
                }
                return _buildSurahList(controller);
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
      decoration: BoxDecoration(
        gradient: AppColor.primaryGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.primary.withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.menu_book_rounded, color: AppColor.gold, size: 28),
              const SizedBox(width: 12),
              Text(
                'Al-Quran',
                style: GoogleFonts.poppins(
                  color: AppColor.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '114 Surah • Bacaan Suci Umat Islam',
            style: GoogleFonts.poppins(
              color: AppColor.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1, end: 0);
  }

  Widget _buildSearchBar(QuranController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColor.primaryLight.withOpacity(0.2),
          ),
        ),
        child: TextField(
          onChanged: controller.searchSurah,
          style: GoogleFonts.poppins(
            color: AppColor.textPrimary,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: 'Cari surah...',
            hintStyle: GoogleFonts.poppins(
              color: AppColor.textMuted,
              fontSize: 14,
            ),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppColor.textMuted,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    ).animate(delay: 200.ms).fadeIn(duration: 400.ms);
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(
              color: AppColor.gold,
              strokeWidth: 2.5,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Memuat daftar surah...',
            style: GoogleFonts.poppins(
              color: AppColor.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(QuranController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              color: AppColor.error,
              size: 50,
            ),
            const SizedBox(height: 16),
            Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: AppColor.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => controller.fetchSurahList(),
              icon: const Icon(Icons.refresh_rounded),
              label: Text('Muat Ulang', style: GoogleFonts.poppins()),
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

  Widget _buildSurahList(QuranController controller) {
    return Obx(() {
      final surahList = controller.filteredSurahList;
      if (surahList.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.search_off_rounded, color: AppColor.textMuted, size: 48),
              const SizedBox(height: 12),
              Text(
                'Surah tidak ditemukan',
                style: GoogleFonts.poppins(
                  color: AppColor.textMuted,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        );
      }
      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        physics: const BouncingScrollPhysics(),
        itemCount: surahList.length,
        itemBuilder: (context, index) {
          return SurahTile(
            surah: surahList[index],
          ).animate(delay: Duration(milliseconds: 50 * (index < 15 ? index : 0)))
              .fadeIn(duration: 300.ms)
              .slideX(begin: 0.05, end: 0);
        },
      );
    });
  }
}
