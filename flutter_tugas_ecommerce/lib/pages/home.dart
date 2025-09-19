import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:flutter_tugas_ecommerce/pages/card.dart';
import 'package:flutter_tugas_ecommerce/widgets/promo.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "TOKO RUSDI",
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Icon(MdiIcons.cartOutline, color: Colors.white),
          ],
        ),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Today's Promo",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 12,
                  children: [
                    PromoComp(label: "Discount 50%"),
                    PromoComp(label: "Product Baru"),
                    PromoComp(label: "Product Keren"),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Our Products",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  // spacing: 12,
                  direction: Axis.horizontal,
                  runSpacing: 25,
                  runAlignment: WrapAlignment.start,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    CardComp(
                      label: "Sepatu Nike 1",
                      harga: "1.400.000",
                      image: "assets/images/shoes1.jpeg",
                    ),
                    CardComp(
                      label: "Sepatu Nike Air Max 97",
                      harga: "2.500.000",
                      image: "assets/images/shoes2.jpeg",
                    ),
                    CardComp(
                      label: "Sepatu Nike Air Force 1 White",
                      harga: "1.400.000",
                      image: "assets/images/shoes3.jpeg",
                    ),
                    CardComp(
                      label: "Sepatu Adidas Samba White",
                      harga: "2.100.000",
                      image: "assets/images/shoes4.jpeg",
                    ),
                    CardComp(
                      label: "Sepatu Nike Air Jordan 4",
                      harga: "2.500.000",
                      image: "assets/images/shoes5.jpeg",
                    ),
                    CardComp(
                      label: "Sepatu Adidas Samba White",
                      harga: "2.100.000",
                      image: "assets/images/shoes6.jpeg",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
