import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        // hilangkan comment dibawah kalau mau make oswald di keseluruhan project
        // fontFamily: 'Oswald',
      ),
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('First Screen')),
      body: Center(
        child: Column(
          children: [
            Text(
              'Custom Font Oswald',
              style: TextStyle(
                // Penambahan parameter [fontFamily] pada TextStyle akan mengubah
                // font-family untuk widget [Text] terkait.
                fontFamily: 'Oswald',
                fontSize: 30,
              ),
            ),
            Text(
              'Teks ini pakai Google Fonts',
              style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}