import 'dart:ui';

import 'package:bicycle_app/screens/productdetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';

class Choosingbicycle extends StatefulWidget {
  const Choosingbicycle({super.key});

  @override
  State<Choosingbicycle> createState() => _ChoosingbicycleState();
}

class _ChoosingbicycleState extends State<Choosingbicycle> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Image.asset("assets/image/image2.png", fit: BoxFit.cover),
          ),

          Positioned(
            top: 60,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 18.0),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Choose Yours \n",
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 30,
                              color: Color.fromRGBO(255, 255, 255, 1),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        TextSpan(
                          text: "Bicycle",
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 30,
                              color: Color.fromRGBO(255, 255, 255, 1),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 50),
                Image.asset("assets/image/icon.png"),
              ],
            ),
          ),

          Positioned(
            top: 170,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                  child: Container(
                    width: 335,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromRGBO(53, 63, 84, 1).withAlpha(150),
                          Color.fromRGBO(34, 40, 52, 1).withAlpha(150),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: Image.asset("assets/image/pngwing2.png"),
                        ),
                        Positioned(
                          top: 20,
                          left: 200,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "EXTREME",
                                  style: GoogleFonts.allertaStencil(
                                    textStyle: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(255, 255, 255, 1),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 130),
                                Text(
                                  "\t\t\t\t\t\t30% OFF",
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(255, 255, 255, 1),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // ///////////////////
          Positioned(
            top: 430,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(width: 25),
                Image.asset("assets/image/icon1.png"),
                SizedBox(width: 15),
                Image.asset("assets/image/icon2.png"),
                SizedBox(width: 15),
                Image.asset("assets/image/icon3.png"),
                SizedBox(width: 15),
                Image.asset("assets/image/icon4.png"),
              ],
            ),
          ),

          Positioned(
            top: 480,
            left: 20,
            right: 25,
            bottom: 0,
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 15,
              crossAxisSpacing: 20,
              childAspectRatio: 0.7,
              children: [
                carddesignWidget(
                  "assets/image/pngwing3.png",
                  "Road Bike",
                  "Kiross",
                  "\$1599.99",
                ),

                carddesignWidget(
                  "assets/image/detailpngwing.png",
                  "Road Bike",
                  "GT Bike",
                  "\$2599.99",
                ),
                carddesignWidget(
                  "assets/image/pngwing5.png",
                  "Road Bike",
                  "Scott",
                  "\$2399.99",
                ),
                carddesignWidget(
                  "assets/image/pngwing6.png",
                  "Road Bike",
                  "Ross",
                  "\$1999.99",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  carddesignWidget(String image, String name, String boldName, String price) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) =>
                Productdetails(image: image, name: boldName, price: price),
          ),
        );
      },
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  Color.fromRGBO(53, 63, 84, 1).withAlpha(150),
                  Color.fromRGBO(34, 40, 52, 1).withAlpha(150),
                ],
              ),
            ),
            child: Stack(
              children: [
                Container(
                  height: 140,
                  width: 160,
                  decoration: BoxDecoration(),
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 130,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color.fromRGBO(196, 196, 196, 1),
                            ),
                          ),
                        ),
                        Text(
                          boldName,
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color.fromRGBO(196, 196, 196, 1),
                            ),
                          ),
                        ),
                        Text(
                          price,
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color.fromRGBO(196, 196, 196, 1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
