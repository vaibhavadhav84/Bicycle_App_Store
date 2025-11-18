import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Chechoutpage extends StatefulWidget {
  const Chechoutpage({super.key});

  @override
  State<Chechoutpage> createState() => _ChechoutpageState();
}

class _ChechoutpageState extends State<Chechoutpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Image.asset("assets/image/image3.png", fit: BoxFit.cover),
          ),
          Positioned(
            top: 50,
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0, left: 10),
              child: Row(
                children: [
                  Text(
                    "My Shopping Cart",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                  ),
                  SizedBox(width: 70),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      height: 40,
                      width: 40,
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
          // /////////////////
          Positioned(
            top: 150,
            left: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      height: 100,
                      width: 110,
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(192, 0, 0, 0),
                        border: Border.all(
                          color: Color.fromRGBO(53, 63, 84, 1),
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(6, 6),
                            blurRadius: 10,
                            spreadRadius: 1,
                            color: Color.fromRGBO(0, 0, 0, 0.025),
                          ),
                          BoxShadow(
                            offset: Offset(-5, -6),
                            blurRadius: 5,
                            spreadRadius: 1,
                            color: Color.fromRGBO(0, 0, 0, 0.025),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          "assets/image/pngwing4.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                // /////////////////////////////
                SizedBox(width: 20),
                Column(
                  children: [
                    Text(
                      "GT Bike",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                    Text(
                      "\$2599.99",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(55, 182, 233, 1),
                        ),
                      ),
                    ),
                  ],
                ),
                // ///////////////////////////////
                SizedBox(width: 30),
                Column(
                  children: [
                    SizedBox(height: 60),
                    Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(30, 30, 30, 0.8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 20,
                            width: 25,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Center(
                                  child: Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            "1",
                            style: GoogleFonts.allertaStencil(
                              textStyle: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            height: 20,
                            width: 25,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 34, 34, 34),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Image.asset(
                                "assets/image/minus.png",
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // ///////////////////
          Positioned(
            top: 280,
            left: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      height: 100,
                      width: 110,
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(192, 0, 0, 0),
                        border: Border.all(
                          color: Color.fromRGBO(53, 63, 84, 1),
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(6, 6),
                            blurRadius: 10,
                            spreadRadius: 1,
                            color: Color.fromRGBO(0, 0, 0, 0.025),
                          ),
                          BoxShadow(
                            offset: Offset(-5, -6),
                            blurRadius: 5,
                            spreadRadius: 1,
                            color: Color.fromRGBO(0, 0, 0, 0.025),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: Image.asset(
                          "assets/image/helmet.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                // /////////////////////////////
                SizedBox(width: 20),
                Column(
                  children: [
                    Text(
                      "Helmet",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                    Text(
                      "\$125.99",
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(55, 182, 233, 1),
                        ),
                      ),
                    ),
                  ],
                ),
                // ///////////////////////////////
                SizedBox(width: 30),
                Column(
                  children: [
                    SizedBox(height: 60),
                    Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(30, 30, 30, 0.8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 20,
                            width: 25,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Center(
                                  child: Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            "1",
                            style: GoogleFonts.allertaStencil(
                              textStyle: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            height: 20,
                            width: 25,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 34, 34, 34),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Image.asset(
                                "assets/image/minus.png",
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          //  /////////////////////////
          Positioned(
            top: 440,
            left: 0,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15.0, bottom: 10),
                  child: Center(
                    child: Text(
                      "Your Bag Qualifies for Free Shipping",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 2.0),
                  child: Container(
                    height: 50,
                    width: 300,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(36, 44, 59, 0.6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 12.0),
                          child: Text(
                            "6Affg5",
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Color.fromRGBO(142, 142, 142, 1),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 110.0),
                          child: Container(
                            height: 45,
                            width: 115,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(
                                colors: [
                                  Color.fromRGBO(55, 182, 233, 1),
                                  Color.fromRGBO(75, 76, 237, 1),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Apply",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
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

                // /////////////////////////////
                SizedBox(height: 30),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    totaltext("Subtotal", "\$2841.99"),
                    totaltext("Delivery fee   ", "\$0"),
                    totaltext("Discount        ", "30%"),
                    totaltext("Total       ", "\$1989.99"),
                  ],
                ),
                // ////////////////////////////////////////////////
                SizedBox(height: 30),
                GestureDetector(
                  onTap: () {
                    // Only show success SnackBar
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        behavior: SnackBarBehavior.floating,
                        margin: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        backgroundColor: Colors.green[700],
                        duration: Duration(seconds: 2),
                        content: Row(
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              color: Colors.white,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                "Successful",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    Future.delayed(Duration(seconds: 2), () {
                      if (!context.mounted) return;
                      Navigator.pop(context);
                    });
                  },
                  child: Container(
                    height: 50,
                    width: 320,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [
                          Color.fromRGBO(55, 182, 233, 1),
                          Color.fromRGBO(75, 76, 237, 1),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "Check Out",
                        style: GoogleFonts.poppins(
                          fontSize: 23,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  totaltext(String title, String price) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0, right: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(255, 255, 255, 1),
            ),
          ),
          SizedBox(width: 180),
          Container(
            decoration: BoxDecoration(),
            child: Padding(
              padding: const EdgeInsets.only(left: 18.0),
              child: Text(
                price,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color.fromRGBO(55, 182, 233, 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
