import 'package:flutter/material.dart';

import 'pages/profilepages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // TEMA MODERN (Material 3)
      theme: ThemeData(
        useMaterial3: true,
        // Kita pakai warna biru dari logo kamu
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4A89FF),
          primary: const Color(0xFF4A89FF),
          surface: const Color(
            0xFFF8FAFF,
          ), // Warna background agak kebiruan dikit biar mewah
        ),

        // Atur gaya teks AppBar secara global supaya konsisten bagus
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Color(0xFF1A1A1A),
            fontSize: 20,
            fontWeight: FontWeight.w700, // Tebal/Bold
            letterSpacing: 1.2,
          ),
        ),

        // Atur bentuk tombol biar ngga kaku (sedikit membulat)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      home: const ProfilePage(),
    );
  }
}
