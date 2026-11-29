import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class Jupiter extends StatelessWidget {
  static final String routeName = '/Jupiter';
  final String topTitle = "Jupiter";
  final String pageTitle = "Jupiter: The Gas Giant";
  final String planetImagePath = "assets/images/jupiter.png";
  final String description =
      "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.";
  final String distanceFromTheSun = "778,547,669";
  final String lengthOfTheDay = "9.92";
  final String orbitalPeriod = "11.86";
  final String radius = "69,911";
  final String mass = "1.898 × 10²⁷";
  final String gravity = "24.79";
  final String surfaceArea = "6.21 × 10¹⁵";
  const Jupiter({super.key});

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
