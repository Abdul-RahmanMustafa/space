import 'package:flutter/material.dart';
import 'package:space_app/planets/jupiter.dart';
import 'package:space_app/planets/mars.dart';
import 'package:space_app/planets/mercury.dart';
import 'package:space_app/planets/neptune.dart';
import 'package:space_app/planets/saturn.dart';
import 'package:space_app/planets/the_earth.dart';
import 'package:space_app/planets/the_moon.dart';
import 'package:space_app/planets/the_sun.dart';
import 'package:space_app/planets/uranus.dart';
import 'package:space_app/planets/venus.dart';


class MainScreen extends StatefulWidget {
  static const String routeName = "/MainScreen";
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final PageController _pageController;
  final ValueNotifier<int> _currentPage = ValueNotifier<int>(0);
  final List<String> _solarSystem = [
    'TheSun',
    'Mercury',
    'Venus',
    'TheEarth',
    'TheMoon',
    'Mars',
    'Jupiter',
    'Saturn',
    'Uranus',
    'Neptune',
  ];
  Map<String,String> routeNames = {
    'TheSun' : TheSun.routeName,
    'Mercury' :Mercury.routeName,
    'Venus' : Venus.routeName,
    'TheEarth' : TheEarth.routeName,
    'TheMoon' : TheMoon.routeName,
    'Mars' : Mars.routeName,
    'Jupiter' : Jupiter.routeName,
    'Saturn' : Saturn.routeName,
    'Uranus' : Uranus.routeName,
    'Neptune' : Neptune.routeName

  };
  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _pageController.addListener(() {
      final next = _pageController.page?.round() ?? 0;
      if (_currentPage.value != next) {
        _currentPage.value = next;
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _currentPage.dispose();
    super.dispose();
  }

  void _navigateToPage(int targetIndex) {
    if (targetIndex >= 0 && targetIndex < _solarSystem.length) {
      _pageController.animateToPage(
        targetIndex,
        duration: Duration(microseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(200),
        child: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          automaticallyImplyLeading: false,
          flexibleSpace: Stack(
            children: [
              Image.asset(
                "assets/images/MainScreen.png",
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "Which planet \nwould you like to explore?",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: "Space Grotesk",
                    ),
                  ),
                ),
              ),
            ],
          ),
          title: Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: Text(
                  "Explore",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              height: 445,
              width: double.infinity,
              child: PageView(
                controller: _pageController,
                children: [
                  Image.asset("assets/images/sun.png"),
                  Image.asset("assets/images/mercury.png"),
                  Image.asset("assets/images/venus.png"),
                  Image.asset("assets/images/earth.png"),
                  Image.asset("assets/images/TheMoon.png"),
                  Image.asset("assets/images/mars.png"),
                  Image.asset("assets/images/jupiter.png"),
                  Image.asset("assets/images/saturn.png"),
                  Image.asset("assets/images/uranus.png"),
                  Image.asset("assets/images/neptune.png"),
                ],
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _navigateToPage(_currentPage.value - 1);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEE403D),
                      foregroundColor: Colors.white,
                      shape: CircleBorder(),
                      iconSize: 21.5,
                    ),
                    child: Icon(Icons.arrow_back),
                  ),
                  ValueListenableBuilder<int>(
                    valueListenable: _currentPage,
                    builder: (context, activeIndex, _) {
                      return Text(
                        _solarSystem[activeIndex],
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                          fontFamily: "Space Gortesk",
                        ),
                      );
                    },
                  ),
                  ElevatedButton(
                    onPressed: () {
                      _navigateToPage(_currentPage.value + 1);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEE403D),
                      foregroundColor: Colors.white,
                      shape: CircleBorder(),
                      iconSize: 21.5,
                    ),
                    child: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 24),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(left: 16, right: 16, bottom: 22),
                  child: SizedBox(
                    height: 60,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, routeNames[_solarSystem[_currentPage.value]]!);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFEE403D),
                        foregroundColor: Colors.white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ValueListenableBuilder<int>(
                            valueListenable: _currentPage,
                            builder: (context, activeIndex, _) {
                              return Text(
                                "Explore ${_solarSystem[activeIndex]}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 20,
                                  fontFamily: "Space Gortesk",
                                ),
                              );
                            },
                          ),
                          Icon(Icons.arrow_forward, size: 22),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
