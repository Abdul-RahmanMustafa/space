import 'package:flutter/material.dart';
import 'package:space_app/screens/home_screen.dart';
import 'package:space_app/planets/jupiter.dart';
import 'package:space_app/screens/main_screen.dart';
import 'package:space_app/planets/mars.dart';
import 'package:space_app/planets/mercury.dart';
import 'package:space_app/planets/neptune.dart';
import 'package:space_app/planets/saturn.dart';
import 'package:space_app/planets/the_earth.dart';
import 'package:space_app/planets/the_moon.dart';
import 'package:space_app/planets/the_sun.dart';
import 'package:space_app/planets/uranus.dart';
import 'package:space_app/planets/venus.dart';

void main() {
  runApp(SpaceApp());
}

class SpaceApp extends StatelessWidget {
  const SpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Color(0xFF0E0E0E)),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (_) => HomeScreen(),
        MainScreen.routeName: (_) => MainScreen(),
        TheSun.routeName : (_) => TheSun(),
        Mercury.routeName : (_) => Mercury(),
        Venus.routeName : (_) => Venus(),
        TheEarth.routeName : (_) => TheEarth(),
        TheMoon.routeName : (_) => TheMoon(),
        Mars.routeName : (_) => Mars(),
        Jupiter.routeName : (_) => Jupiter(),
        Saturn.routeName : (_) => Saturn(),
        Uranus.routeName : (_) => Uranus(),
        Neptune.routeName : (_) => Neptune(),
      },
    );
  }
}
