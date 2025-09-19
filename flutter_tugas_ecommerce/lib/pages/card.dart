import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:google_fonts/google_fonts.dart';

class CardComp extends StatelessWidget {
  final String label;
  final String harga;
  final String image;
  const CardComp({
    required this.label,
    required this.harga,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      height: 260,
      decoration: BoxDecoration(
        // color: Colors.orange,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepOrange),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 140,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.only(
                      topRight: Radius.circular(17),
                      topLeft: Radius.circular(17),
                    ),
                    child: Image.asset("$image", fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: Container(
                    // padding: EdgeInsets.all(20),
                    width: 60,
                    height: 20,
                    decoration: BoxDecoration(color: Colors.deepOrange),
                    child: Center(
                      child: Text(
                        "50% OFF",
                        style: GoogleFonts.interTight(fontSize: 10),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    // padding: EdgeInsets.all(20),
                    width: 90,
                    height: 20,
                    decoration: BoxDecoration(color: Colors.orange),
                    child: Center(
                      child: Text(
                        "GRATIS ONGKIR",
                        style: GoogleFonts.interTight(fontSize: 10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$label",
                  style: GoogleFonts.interTight(fontWeight: FontWeight.w600),
                ),
                Text(
                  "$harga",
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey,
                    // fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  // spacing: 5,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text(
                          "BELI",
                          style: GoogleFonts.interTight(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(14),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(MdiIcons.heartOutline),
                      onPressed: () {},
                      color: Colors.orange,
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(MdiIcons.replyOutline),
                      color: Colors.orange,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
