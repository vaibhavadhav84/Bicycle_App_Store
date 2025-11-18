import 'package:bicycle_app/screens/choosingbicycle.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Onboardingpage extends StatefulWidget {
  const Onboardingpage({super.key});

  @override
  State<Onboardingpage> createState() => _OnboardingpageState();
}

class _OnboardingpageState extends State<Onboardingpage> {
  double posi = 0;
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
          Positioned(
            top: 60,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 140.0),
                  child: Image.asset("assets/image/logo.png"),
                ),
              ],
            ),
          ),
          Positioned(
            top: 180,
            child: SizedBox(
              height: 500,
              width: 400,
              child: Image.asset("assets/image/pngwing.png", fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 690,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Choosingbicycle()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 150.0),
                child: Container(
                  height: 60,
                  width: 450,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(36, 44, 59, 1),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Draggable Circle Button
                      Positioned(
                        left: posi,
                        top: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onHorizontalDragUpdate: (details) {
                            posi += details.delta.dx;
                            if (posi < 0) posi = 0;
                            if (posi > 150) posi = 150;

                            if (posi >= 150) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Choosingbicycle(),
                                ),
                              );
                            }
                            setState(() {});
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.blue,
                              ),
                              child: Icon(Icons.arrow_forward_ios),
                            ),
                          ),
                        ),
                      ),

                      // Get Start text
                      Positioned(
                        left: 80,
                        top: 15,
                        child: Text(
                          "Get Start",
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color.fromRGBO(255, 255, 255, 1),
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
        ],
      ),
    );
  }
}
