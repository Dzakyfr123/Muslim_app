import 'package:flutter/material.dart';
import 'package:flutter_application_2/config/app_color.dart';
import 'package:flutter_application_2/models/asmaul_husna_model.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class AsmaulHusnaPage extends StatelessWidget {
  const AsmaulHusnaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColor.darkBg,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: AppColor.gold, size: 28),
                  const SizedBox(width: 12),
                  Text(
                    'Asmaul Husna',
                    style: GoogleFonts.poppins(
                      color: AppColor.textPrimary,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: asmaulHusnaList.length,
                itemBuilder: (context, index) {
                  final item = asmaulHusnaList[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColor.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColor.primaryLight.withOpacity(0.2),
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.arab,
                          style: GoogleFonts.amiri(
                            color: AppColor.gold,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.latin,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: AppColor.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Expanded(
                          child: Text(
                            item.arti,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              color: AppColor.textMuted,
                              fontSize: 11,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ).animate(delay: Duration(milliseconds: 20 * (index < 20 ? index : 0)))
                   .fadeIn(duration: 300.ms)
                   .slideY(begin: 0.1, end: 0);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
