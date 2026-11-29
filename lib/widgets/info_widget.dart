import 'package:flutter/material.dart';
import 'package:space_app/screens/main_screen.dart';

class InfoWidget extends StatelessWidget {
  String topTitle;
  String pageTitle;
  String planetImagePath;
  String description;
  String distanceFromTheSun;
  String lengthOfTheDay;
  String orbitalPeriod;
  String radius;
  String mass;
  String gravity;
  String surfaceArea;
  InfoWidget({
    super.key,
    required this.topTitle,
    required this.pageTitle,
    required this.planetImagePath,
    required this.description,
    required this.distanceFromTheSun,
    required this.lengthOfTheDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.mass,
    required this.gravity,
    required this.surfaceArea,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: AppBar(
          automaticallyImplyLeading: true,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          flexibleSpace: Stack(
            children: [
              Image.asset(
                "assets/images/MainScreen.png",
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Color(0xFF0E0E0E),
                    ],
                    stops: [
                      0 , 0.81
                    ]
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    pageTitle,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: "Space Grotesk",
                    ),
                  ),
                ),
              ),
            ],
          ),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
            style: IconButton.styleFrom(
              backgroundColor: Color(0xFFEE403D),
              iconSize: 21.5,
            ),
          ),

          title: Stack(
            children: [
              Text(
                topTitle,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          centerTitle: true,
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(left: 16, right: 16),
          children: [
            Align(
              alignment: Alignment.center,
              child: Image.asset(planetImagePath),
            ),
            Padding(
              padding: EdgeInsets.only(top: 36, bottom: 8),
              child: Text(
                "About",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Text(
                description,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Text(
                "Distance from Sun (km): $distanceFromTheSun",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Text(
                "Length of Day (hours) : $lengthOfTheDay",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Text(
                "Orbital Period (Earth years) : $orbitalPeriod",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Text(
                "Radius (km) : $radius",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Text(
                "Mass (kg) : $mass",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Text(
                "Gravity (m/s²) : $gravity",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Text(
                "Surface Area (km²) : $surfaceArea",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
