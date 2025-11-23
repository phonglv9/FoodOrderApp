import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Trang chủ", style: GoogleFonts.poppins()),
      ),
      body: const Center(
        child: Text(
          "Chào mừng đến app đặt món ăn!",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
