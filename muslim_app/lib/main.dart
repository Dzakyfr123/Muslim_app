import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Shalat, Doa, Quran
import 'repository/shalat_repository.dart';
import 'viewmodel/shalat_view_model.dart';
import 'viewmodel/doa_viewmodel.dart';
import 'viewmodel/quran_viewmodel.dart';

// Chat AI
import 'services/gemini_services.dart';
import 'viewmodel/chat_viewmodel.dart';

// UI
import 'view/splash_page.dart';
import 'view/chat_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // ======================
        // SHALAT
        // ======================
        Provider<ShalatRepository>(
          create: (_) => ShalatRepository(),
        ),

        ChangeNotifierProvider<ShalatViewModel>(
          create: (context) => ShalatViewModel(
            context.read<ShalatRepository>(),
          ),
        ),

        // ======================
        // DOA & QURAN
        // ======================
        ChangeNotifierProvider<DoaViewModel>(
          create: (_) => DoaViewModel(),
        ),

        ChangeNotifierProvider<QuranViewModel>(
          create: (_) => QuranViewModel(),
        ),

        // ======================
        // GEMINI AI
        // ======================
        Provider<GeminiService>(
          create: (_) => GeminiService(
            'AIzaSyDWe_ts4f1m3SmA25TdkySQB2k8Zr7ubVw', // 🔥 GANTI API KEY
          ),
        ),

        ChangeNotifierProvider<ChatViewModel>(
          create: (context) => ChatViewModel(
            context.read<GeminiService>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Muslim App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),

      // kamu bisa ganti ini ke MenuPage kalau mau
      home: const SplashPage(),

      // OPTIONAL: route ke chatbot
      routes: {
        '/chat': (_) => ChatScreen(),
      },
    );
  }
}