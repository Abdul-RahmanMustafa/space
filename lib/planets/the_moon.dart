import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class TheMoon extends StatelessWidget {
  static final String routeName = '/TheMoon';
  final String topTitle = "The Moon";
  final String pageTitle = "The Moon: Our Night Sky's Beacon";
  final String planetImagePath = "assets/images/TheMoon.png";
  final String description =
      "The Moon is Earth's only natural satellite and a familiar fixture in our night sky. Its composition is rocky and cratered, reflecting sunlight to illuminate the night due to its lack of its own light source. The Moon influences Earth's ocean tides through its gravitational pull and is believed to have formed from a cosmic collision between early Earth and a Mars-sized body billions of years ago.";
  final String distanceFromTheSun = "149,600,000";
  final String lengthOfTheDay = "708.7";
  final String orbitalPeriod = "0.075";
  final String radius = "1,737.4";
  final String mass = "7.35 × 10²²";
  final String gravity = "1.62";
  final String surfaceArea = "37,936,700";
  const TheMoon({super.key});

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
