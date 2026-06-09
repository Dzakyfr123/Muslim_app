import 'package:flutter/material.dart';
import 'package:flutter_application_2/config/app_color.dart';
import 'package:flutter_application_2/view/page/dashboard.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const DashboardPage(),
            transitionDuration: const Duration(milliseconds: 800),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0A1A0C),
              Color(0xFF142216),
              Color(0xFF1B5E20),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // Mosque icon
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColor.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.primary.withOpacity(0.5),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                    BoxShadow(
                      color: AppColor.gold.withOpacity(0.2),
                      blurRadius: 40,
                      spreadRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.mosque_rounded,
                  size: 60,
                  color: AppColor.gold,
                ),
              )
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    duration: 800.ms,
                    curve: Curves.easeOutBack,
                  ),
              const SizedBox(height: 30),
              // App name
              Text(
                'Muslim App',
                style: GoogleFonts.poppins(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColor.textPrimary,
                  letterSpacing: 1.5,
                ),
              )
                  .animate(delay: 400.ms)
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: 0.3, end: 0),
              const SizedBox(height: 8),
              Text(
                'Al-Quran • Kiblat • Sholat • Dzikir',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppColor.textSecondary,
                  letterSpacing: 1,
                ),
              )
                  .animate(delay: 700.ms)
                  .fadeIn(duration: 600.ms),
              const Spacer(flex: 2),
              // Bismillah text
              Text(
                'بِسْمِ ٱللَّهِ ٱلرَّحْمَنِ ٱلرَّحِيمِ',
                style: GoogleFonts.amiri(
                  fontSize: 24,
                  color: AppColor.gold.withOpacity(0.8),
                ),
              )
                  .animate(delay: 1000.ms)
                  .fadeIn(duration: 800.ms),
              const SizedBox(height: 8),
              Text(
                'Dengan Nama Allah Yang Maha Pengasih Lagi Maha Penyayang',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: AppColor.textMuted,
                ),
                textAlign: TextAlign.center,
              )
                  .animate(delay: 1200.ms)
                  .fadeIn(duration: 600.ms),
              const SizedBox(height: 40),
              // Loading indicator
              SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColor.gold.withOpacity(0.6),
                  ),
                ),
              )
                  .animate(delay: 1500.ms)
                  .fadeIn(duration: 400.ms),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
