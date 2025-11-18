import 'dart:ui';

import 'package:bicycle_app/screens/checkoutpage.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Productdetails extends StatefulWidget {
  final String image;
  final String name;
  final String price;

  const Productdetails({
    super.key,
    required this.image,
    required this.name,
    required this.price,
  });

  @override
  State<Productdetails> createState() => _ProductdetailsState();
}

class _ProductdetailsState extends State<Productdetails> {
  final controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Image.asset("assets/image/image.png", fit: BoxFit.cover),
          ),

          // /////////
          Positioned(
            top: 60,
            child: Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: Row(
                children: [
                  Text(
                    widget.name,
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                  ),
                  SizedBox(width: 200),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(),
                      child: Image.asset(
                        "assets/image/arrowback.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // //////////////
          Positioned(
            top: 120,
            child: Column(
              children: [
                Container(
                  height: 340,
                  width: 340,
                  decoration: BoxDecoration(),
                  child: Image.asset(widget.image, fit: BoxFit.cover),
                ),
                SmoothPageIndicator(
                  controller: controller, // PageController
                  count: 3,
                  effect: WormEffect(
                    radius: 10,
                    dotHeight: 10,
                    dotWidth: 10,
                    offset: 10,
                    dotColor: Colors.white,
                    activeDotColor: Colors.black,
                  ),
                  onDotClicked: (index) {},
                ),
              ],
            ),
          ),
          // ////////////////////////////////////////
          Positioned(
            top: 500,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 10),
                child: Container(
                  height: 450,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    border: Border.all(width: 1, color: Colors.white),
                    borderRadius: BorderRadius.circular(30),
                    color: Color.fromRGBO(89, 0, 0, 0),
                    gradient: LinearGradient(
                      colors: [
                        Color.fromRGBO(53, 63, 84, 1),
                        Color.fromRGBO(34, 40, 52, 0),
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 18.0, left: 18),
                            child: Container(
                              height: 35,
                              width: 110,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Color.fromRGBO(36, 44, 59, 1),
                              ),
                              child: Center(
                                child: Text(
                                  "Description",
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Color.fromRGBO(255, 255, 255, 1),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 90),
                          Padding(
                            padding: const EdgeInsets.only(
                              right: 18.0,
                              top: 18,
                            ),
                            child: Container(
                              height: 35,
                              width: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Color.fromRGBO(72, 92, 236, 1),
                              ),
                              child: Center(
                                child: Text(
                                  "Specification",
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Color.fromRGBO(255, 255, 255, 1),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: SizedBox(
                          height: 300,
                          width: 350,
                          child: Text(
                            "Lorem ipsum dolor sit amet. Ab tenetur molestias vel rerum cupiditate qui dolores consequatur et asperiores sunt ea magnam dolorem qui consectetur omnis. Ut error voluptas qui tempora provident aut necessitatibus voluptas rem eveniet nulla ut accusantium dignissimos aut facilis perspiciatis anatus quia.",
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                                color: Color.fromRGBO(255, 255, 255, 1),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // //////////////
          Positioned(
            top: 720,
            child: Container(
              height: 80,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, -8),
                    blurRadius: 18,
                    spreadRadius: 0,
                  ),
                ],
                color: Color.fromRGBO(36, 44, 59, 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Center(
                    child: Text(
                      widget.price,
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Chechoutpage()),
                      );
                    },
                    child: Center(
                      child: Container(
                        height: 40,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            colors: [
                              Color.fromRGBO(55, 182, 233, 1),
                              Color.fromRGBO(75, 76, 237, 1),
                            ],
                          ),
                        ),
                        child: Center(child: Text("Buy Now")),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
