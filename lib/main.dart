import 'package:flutter/material.dart';
import 'theme/app_colors.dart';
import 'pages/shell.dart';

void main() => runApp(const HikingRentApp());

class HikingRentApp extends StatelessWidget {
  const HikingRentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sewa Alat Mendaki',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimary,
          primary: kPrimary,
          secondary: kPrimaryDark,
          surface: kCard,
        ),
        scaffoldBackgroundColor: kBg,
        appBarTheme: const AppBarTheme(
          backgroundColor: kBar,
          foregroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        // Navbar bawah: latar ungu, menu aktif memakai aksen kuning
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: kBar,
          indicatorColor: kAccent,
          iconTheme: WidgetStateProperty.resolveWith(
            (s) => IconThemeData(
              color: s.contains(WidgetState.selected)
                  ? kPrimaryDark
                  : Colors.white70,
            ),
          ),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (s) => TextStyle(
              fontSize: 12,
              fontWeight: s.contains(WidgetState.selected)
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: s.contains(WidgetState.selected)
                  ? Colors.white
                  : Colors.white70,
            ),
          ),
        ),
        // Badge jumlah keranjang memakai aksen
        badgeTheme: const BadgeThemeData(
          backgroundColor: kAccent,
          textColor: kPrimaryDark,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const Shell(),
    );
  }
}