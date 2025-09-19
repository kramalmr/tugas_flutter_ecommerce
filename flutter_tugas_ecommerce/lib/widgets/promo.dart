import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PromoComp extends StatelessWidget {
  final String label;
  const PromoComp({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 28, vertical: 15),
      child: Text(
        label,
        style: GoogleFonts.interTight(
          color: Colors.deepOrange,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
      decoration: BoxDecoration(
        // color: Colors.orange,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepOrange),
      ),
    );
  }
}
