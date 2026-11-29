import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class Mars extends StatelessWidget {
  static final String routeName = '/Mars';
  final String topTitle = "Mars";
  final String pageTitle = "Mars: The Red Planet";
  final String planetImagePath = "assets/images/mars.png";
  final String description =
      "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface.";
  final String distanceFromTheSun = "227,943,824";
  final String lengthOfTheDay = "24.62";
  final String orbitalPeriod = "1.88";
  final String radius = "3389.5";
  final String mass = "6.39 × 10²³";
  final String gravity = "3.71";
  final String surfaceArea = "1.45 × 10⁸";
  const Mars({super.key});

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
