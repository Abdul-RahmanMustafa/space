import 'package:flutter/material.dart';
import 'package:space_app/screens/main_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "/HomeScreen";
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Image.asset("assets/images/Home Screen Image.png"),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding:  EdgeInsets.only(left: 16),
                child: Text(
                  "Explore\nThe\nUniverse",
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.white),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding:  EdgeInsets.only(left: 16,right: 16),
                child: SizedBox(
                  height: 60,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, MainScreen.routeName);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEE403D),
                      foregroundColor: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Explore", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),),
                        Icon(Icons.arrow_forward, size: 22,),
                      ],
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
