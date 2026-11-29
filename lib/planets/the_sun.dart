import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class TheSun extends StatelessWidget {
  const TheSun({super.key});
  static final String routeName = "/TheSun";
  final String topTitle = "The Sun";
  final String pageTitle = "The Sun: Our Solar System's Star";
  final String planetImagePath = "assets/images/sun.png";
  final String description =
      "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.";
  final String distanceFromTheSun = "0";
  final String lengthOfTheDay = "0";
  final String orbitalPeriod = "0";
  final String radius = "695,700";
  final String mass = "1.989 × 10³⁰";
  final String gravity = "274";
  final String surfaceArea = "6.09 × 10¹²";

  @override
  Widget build(BuildContext context) {
    return InfoWidget(
      topTitle: topTitle,
      pageTitle: pageTitle,
      planetImagePath: planetImagePath,
      description: description,
      distanceFromTheSun: distanceFromTheSun,
      lengthOfTheDay: lengthOfTheDay,
      orbitalPeriod: orbitalPeriod,
      radius: radius,
      mass: mass,
      gravity: gravity,
      surfaceArea: surfaceArea,
    );
  }
}
