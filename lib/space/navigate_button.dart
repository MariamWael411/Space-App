import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../assets/color_app.dart';
import 'home.dart';

double height(BuildContext context) => MediaQuery.of(context).size.height;

double width(BuildContext context) => MediaQuery.of(context).size.width;

class NavigateButton extends StatelessWidget {
  VoidCallback onPressed;
  String text;

  NavigateButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width(context) * 0.04,
        vertical: height(context) * 0.02,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorApp.red,
          padding: EdgeInsets.all(18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: ColorApp.white,
              ),
            ),
            Icon(Icons.arrow_forward, color: ColorApp.white, weight: 3),
          ],
        ),
      ),
    );
  }
}
