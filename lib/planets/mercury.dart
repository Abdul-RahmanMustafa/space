import 'package:flutter/material.dart';
import 'package:space_app/widgets/info_widget.dart';

class Mercury extends StatelessWidget {
  static final String routeName = '/Mercury';
  const Mercury({super.key});
  final String topTitle = "Mercury";
  final String pageTitle = "Mercury: The Closest Planet";
  final String planetImagePath = "assets/images/mercury.png";
  final String description =
      "Mercury is the scorched, rocky messenger of our solar system, a small and cratered world that orbits closest to the Sun under the intense glare of its gravitational pull. Its extreme environment is defined by dramatic temperature swings, where blistering daylight transitions into freezing nights due to its lack of a thick atmosphere to trap heat. Mercury’s iron-rich core, which makes up a massive portion of its interior, generates a surprisingly active magnetic field that constantly battles the powerful solar winds, leaving a planet of dynamic contrasts despite its barren appearance.";
  final String distanceFromTheSun = "57,909,227";
  final String lengthOfTheDay = "1407.6";
  final String orbitalPeriod = "0.24";
  final String radius = "2439.7";
  final String mass = "3.301 × 10²³";
  final String gravity = "3.7";
  final String surfaceArea = "7.48 × 10⁷";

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
