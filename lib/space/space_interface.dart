import 'package:flutter/material.dart';
import '../assets/image_app.dart';
import 'home.dart';
import 'navigate_button.dart';

class SpaceInterface extends StatelessWidget {
  static String routName = 'Interface_screen';

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          ImageApp.background,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            NavigateButton(
              text: 'Explore',
              onPressed: () {
                Navigator.of(context).pushNamed(Home.routName);
              },
            ),
          ],
        ),
      ],
    );
  }
}
