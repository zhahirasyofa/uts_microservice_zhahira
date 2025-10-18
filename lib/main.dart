import 'package:flutter/material.dart';
import 'screen/login_page.dart';
import 'screen/page_list_pegawai.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color maroon = Color(0xFF800000);
  static const Color maroonDark = Color(0xFF5B0000);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistem Informasi Data Pegawai Sehat Selalu Care',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: maroon,
        scaffoldBackgroundColor: Colors.grey[50],
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.red,
        ).copyWith(
          primary: maroon,
          secondary: maroonDark,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: maroon,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            color: maroon,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: maroon,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          centerTitle: true,
        ),
      ),
      home: const LoginPage(),
      routes: {
        '/listPegawai': (context) => const PageListPegawai(),
      },
    );
  }
}
