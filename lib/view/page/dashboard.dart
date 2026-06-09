import 'package:flutter/material.dart';
import 'package:flutter_application_2/config/app_color.dart';
import 'package:flutter_application_2/controller/prayer_controller.dart';
import 'package:flutter_application_2/view/page/home.dart';
import 'package:flutter_application_2/view/page/quran_page.dart';
import 'package:flutter_application_2/view/page/qibla_page.dart';
import 'package:flutter_application_2/view/page/dzikir_page.dart';
import 'package:flutter_application_2/view/page/asmaul_husna_page.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final PrayerController prayerController = Get.put(PrayerController());

  final List<Widget> _pages = [
    const HomePage(),
    const QuranPage(),
    const QiblaPage(),
    const DzikirPage(),
    const AsmaulHusnaPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.darkBg,
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColor.surface,
          border: Border(
            top: BorderSide(
              color: AppColor.primaryLight.withOpacity(0.2),
              width: 1,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.home_rounded, 'Home'),
                _buildNavItem(1, Icons.menu_book_rounded, 'Quran'),
                _buildQiblaNavItem(),
                _buildNavItem(3, Icons.touch_app_rounded, 'Dzikir'),
                _buildNavItem(4, Icons.auto_awesome, 'Asmaul\nHusna'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.primary.withOpacity(0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColor.gold : AppColor.textMuted,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: isSelected ? AppColor.gold : AppColor.textMuted,
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQiblaNavItem() {
    bool isSelected = _selectedIndex == 2;
    return GestureDetector(
      onTap: () => _onItemTapped(2),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColor.primaryGradient : null,
          color: isSelected ? null : AppColor.surfaceCard,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppColor.gold : AppColor.primaryLight.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColor.primary.withOpacity(0.5),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ]
              : null,
        ),
        child: Icon(
          Icons.explore_rounded,
          color: isSelected ? AppColor.gold : AppColor.textMuted,
          size: 26,
        ),
      ),
    );
  }
}
