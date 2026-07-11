import 'package:flutter/material.dart';
import 'package:planet_app/space/home.dart';
import 'package:planet_app/space/planet_details.dart';
import 'package:planet_app/space/space_interface.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SpaceInterface.routName,
      routes: {
        SpaceInterface.routName: (context) => SpaceInterface(),
        Home.routName: (context) => Home(),
        PlanetDetails.routName: (context) => PlanetDetails(),
      },
    );
  }
}
