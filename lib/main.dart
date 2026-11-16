import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'src/ui/pages/events_home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Acara Sekolah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D62BF),
          primary: const Color(0xFF0D62BF),
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D62BF),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const EventsHomePage(),
    );
  }
}
