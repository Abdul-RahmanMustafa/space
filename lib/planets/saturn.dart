import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class Saturn extends StatelessWidget {
  static final String routeName = '/Saturn';
  final String topTitle = "Saturn";
  final String pageTitle = "Saturn: The Ringed Planet";
  final String planetImagePath = "assets/images/saturn.png";
  final String description =
      "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.";
  final String distanceFromTheSun = "1,426,666,422";
  final String lengthOfTheDay = "10.66";
  final String orbitalPeriod = "29.46";
  final String radius = "58,232";
  final String mass = "5.683 × 10²⁶";
  final String gravity = "10.44";
  final String surfaceArea = "4.27 × 10¹⁵";
  const Saturn({super.key});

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
