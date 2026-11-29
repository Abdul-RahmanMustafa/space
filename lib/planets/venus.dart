import 'package:flutter/material.dart';

import '../widgets/info_widget.dart';

class Venus extends StatelessWidget {
  static final String routeName = '/Venus';
  final String topTitle = "Venus";
  final String pageTitle = "Venus: Earth's Toxic Twin";
  final String planetImagePath = "assets/images/venus.png";
  final String description ="Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.";
  final String distanceFromTheSun = "108,209,072";
  final String lengthOfTheDay = "5832.2";
  final String orbitalPeriod = "0.62";
  final String radius = "6051.8";
  final String mass = "4.867 × 10²⁴";
  final String gravity = "8.87";
  final String surfaceArea = "4.60 × 10⁸";
  const Venus({super.key});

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
