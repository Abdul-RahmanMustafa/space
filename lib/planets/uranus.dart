import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class Uranus extends StatelessWidget {
  static final String routeName = '/Uranus';
  final String topTitle = "Uranus";
  final String pageTitle = "Uranus: The Tilted Planet";
  final String planetImagePath = "assets/images/uranus.png";
  final String description =
      "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.";
  final String distanceFromTheSun = "2,870,990,000";
  final String lengthOfTheDay = "17.24";
  final String orbitalPeriod = "84.01";
  final String radius = "25,362";
  final String mass = "8.681 × 10²⁵";
  final String gravity = "8.69";
  final String surfaceArea = "8.1 × 10¹⁵";
  const Uranus({super.key});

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
