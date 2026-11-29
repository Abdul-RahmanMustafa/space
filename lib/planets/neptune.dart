import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class Neptune extends StatelessWidget {
  static final String routeName = '/Neptune';
  final String topTitle = "Neptune";
  final String pageTitle = "Neptune: The Distant World";
  final String planetImagePath = "assets/images/neptune.png";
  final String description =
      "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.";
  final String distanceFromTheSun = "4,498,252,900";
  final String lengthOfTheDay = "16.11";
  final String orbitalPeriod = "164.8";
  final String radius = "24,622";
  final String mass = "1.024 × 10²⁶";
  final String gravity = "11.15";
  final String surfaceArea = "7.65 × 10¹⁵";
  const Neptune({super.key});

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
