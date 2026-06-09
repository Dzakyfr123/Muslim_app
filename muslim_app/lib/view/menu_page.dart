import 'package:flutter/material.dart';
import 'shalat_page.dart';
import 'quran_page.dart';
import 'doa_page.dart';
import 'chat_page.dart'; // ⬅️ tambahkan ini

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  Color hexToColor(String hex) {
  hex = hex.replaceAll('#', '');
  return Color(int.parse('0xFF$hex'));
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
     appBar: AppBar(
    
  backgroundColor:  hexToColor("#2FA084"),
  elevation: 0,
  toolbarHeight: 200, // 
  title: const Padding(
    padding: EdgeInsets.only(top:1 ), 
    child: Text(
      'Muslim',
      style: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 100,
      ),
    ),
  ),
  centerTitle: true,
),

      body: Container(
       decoration: const BoxDecoration(
  gradient: LinearGradient(
    colors: [
      Color(0xFF2FA084),
      Color(0xFF6FCF97), // warna transisi (optional)
      Color(0xFFEEEEEE),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  ),
),
        child: Column(
          children: [
            const Spacer(), // ⬅️ ini yang bikin turun

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _menuItem(
                  context,
                  icon: Icons.access_time,
                  title: 'Jadwal Shalat',
                  page: const ShalatPage(),
                ),
                _menuItem(
                  context,
                  icon: Icons.menu_book,
                  title: 'Al-Qur\'an',
                  page: const QuranPage(),
                ),
                _menuItem(
                  context,
                  icon: Icons.favorite,
                  title: 'Doa',
                  page: const DoaPage(),
                ),
              ],
            ),

            const Spacer(flex: 1), // ⬅️ kasih jarak bawah
          ],
        ),
      ),

    
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
            ),
          ],
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChatScreen()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: hexToColor("#2FA084"),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.chat, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "Chat Bot",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget page,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        width: 110,
        height: 110,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(2, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color:  hexToColor("#2FA084")),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}