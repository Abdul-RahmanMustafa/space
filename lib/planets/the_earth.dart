import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class TheEarth extends StatelessWidget {
  static final String routeName = '/TheEarth';
  final String topTitle = "The Earth";
  final String pageTitle = "Earth: Our Blue Marble";
  final String planetImagePath = "assets/images/earth.png";
  final String description = "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.";
  final String distanceFromTheSun = "149,598,026";
  final String lengthOfTheDay = "23.93";
  final String orbitalPeriod = "1";
  final String radius = "6371";
  final String mass = "5.972 × 10²⁴";
  final String gravity = "9.81";
  final String surfaceArea = "5.10 × 10⁸";
  const TheEarth({super.key});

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
