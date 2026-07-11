import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../assets/color_app.dart';
import '../assets/image_app.dart';
import 'navigate_button.dart';

class ExplorePlanet extends StatelessWidget {
  String imagePath;
  String planetName;
  VoidCallback nextPage;
  VoidCallback previousPage;
  VoidCallback showDetails;

  ExplorePlanet({
    required this.imagePath,
    required this.planetName,
    required this.nextPage,
    required this.previousPage,
    required this.showDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset(imagePath),
        Padding(
          padding: EdgeInsets.all(width(context) * 0.04),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                onPressed: () {
                  previousPage();
                },
                child: Icon(Icons.arrow_back, color: ColorApp.white, weight: 2),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorApp.red,
                  shape: CircleBorder(),
                  padding: EdgeInsets.all(14),
                ),
              ),
              Text(
                planetName,

                style: TextStyle(
                  decoration: TextDecoration.none,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: ColorApp.white,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  nextPage();
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: ColorApp.white,
                  weight: 2,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorApp.red,
                  shape: CircleBorder(),
                  padding: EdgeInsets.all(14),
                ),
              ),
            ],
          ),
        ),
        NavigateButton(text: 'Explore $planetName', onPressed: showDetails),
      ],
    );
  }
}
