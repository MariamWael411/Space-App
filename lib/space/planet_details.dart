import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:planet_app/assets/image_3D_app.dart';
import 'package:planet_app/model/details_data.dart';
import 'package:planet_app/space/navigate_button.dart';

import '../assets/color_app.dart';
import '../assets/image_app.dart';
import 'home.dart';

class PlanetDetails extends StatelessWidget {
  static String routName = 'planetDetails_Screen';
  late DetailsData args;

  @override
  Widget build(BuildContext context) {
    args = ModalRoute.of(context)?.settings.arguments as DetailsData;

    return Stack(
      children: [
        Image.asset(
          ImageApp.planetDetailsBackground,
          height: double.infinity,
          width: double.infinity,
          fit: BoxFit.fill,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width(context) * 0.04),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              leadingWidth: 40,
              backgroundColor: Colors.transparent,
              leading: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(Home.routName);
                },
                child: Icon(Icons.arrow_back, color: ColorApp.white, weight: 2),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorApp.red,
                  shape: CircleBorder(),
                  padding: EdgeInsets.zero,
                ),
              ),
              title: Text(
                args.planetName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: ColorApp.white,
                ),
              ),
              centerTitle: true,
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height(context) * 0.02),
                child: Column(
                  spacing: height(context) * 0.02,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      args.planetDescribtion,

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: ColorApp.white,
                      ),
                    ),
                    Container(
                      width: width(context) * 0.9,
                      height: height(context) * 0.4,

                      child: Flutter3DViewer(src: args.imagePath),
                    ),
                    Text(
                      'About',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: ColorApp.white,
                      ),
                    ),

                    Text(
                      args.planetDetails,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                        color: ColorApp.white,
                      ),
                    ),

                    Text(
                      'Distance from Sun (km) : ${args.numbersList[0]}\n\n'
                      'Length of Day (hours) : ${args.numbersList[1]}\n\n'
                      'Orbital Period (Earth years) : ${args.numbersList[2]}\n\n'
                      'Radius (km) : ${args.numbersList[3]}1\n\n'
                      'Mass (kg) : ${args.numbersList[4]}\n\n'
                      'Gravity (m/s²) : ${args.numbersList[5]}\n\n'
                      'Surface Area (km²) : ${args.numbersList[6]}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: ColorApp.white,
                      ),
                    ),
                    SizedBox(height: height(context) * 0.03),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
