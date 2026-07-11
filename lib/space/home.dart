import 'package:flutter/material.dart';
import 'package:planet_app/assets/image_3D_app.dart';
import 'package:planet_app/model/details_data.dart';
import 'package:planet_app/space/planet_details.dart';

import '../assets/image_app.dart';
import '../model/planet_model.dart';
import 'explore_planet.dart';

class Home extends StatefulWidget {
  static String routName = 'home_screen';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<DetailsData> planetDetailsList = [
    DetailsData(
      planetName: 'Sun',
      imagePath: Image3dApp.sun,
      numbersList: [
        '0',
        '0',
        '0',
        '695700',
        '1.989 × 10³⁰',
        '274',
        '6.09 × 10¹²',
      ],
      planetDescribtion: "The Sun: Our Solar System 's Star",
      planetDetails:
          "The Sun is the heart of our solar system, a "
          "massive ball of plasma that provides heat, light, and energy "
          "to everything within its gravitational pull. Its immense size "
          "and temperature are fueled by nuclear fusion, a process that combines "
          "hydrogen atoms into helium, releasing vast amounts of energy. "
          "The Sun's magnetic field, which is constantly changing, influences "
          "solar activity like sunspots and solar flares, "
          "affecting space weather and potentially disrupting Earth-based technologies.",
    ),
    DetailsData(
      planetName: 'Mercury',
      imagePath: Image3dApp.mercury,
      numbersList: [
        '57909227',
        '1407.6',
        '0.24',
        '2439.7',
        '3.301 × 10²³',
        '3.7',
        '7.48 × 10⁷',
      ],
      planetDescribtion: 'Mercury: The Closest Planet',
      planetDetails:
          "Mercury is the closest planet to the Sun and the smallest in our solar system, a scarred rocky ball that speeds rapidly along its orbital path. Due to its extreme proximity to the Sun and its lack of a substantial atmosphere to trap heat, it experiences the most drastic temperature swings in the solar system; its sun-facing side reaches scorching temperatures hot enough to melt lead, while its night side plummets to bone-chilling sub-zero levels. The planet's heavily cratered surface, resembling Earth's Moon, is constantly shaped by intense solar winds, making it a unique natural laboratory for studying how rocky bodies interact with fierce stellar radiation.",
    ),
    DetailsData(
      planetName: 'Venus',
      imagePath: Image3dApp.venus,
      numbersList: [
        '108209072',
        '5832.2',
        '0.62',
        '6051.8',
        '4.867 × 10²⁴',
        '8.87',
        '4.60 × 10⁸',
      ],
      planetDescribtion: "Venus: Earth's Toxic Twin",
      planetDetails:
          "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.",
    ),
    DetailsData(
      planetName: 'Earth',
      imagePath: Image3dApp.earth,
      numbersList: [
        '149598026',
        ' 23.93',
        '1',
        '6371',
        '5.972 × 10²⁴',
        '9.81',
        '5.10 × 10⁸',
      ],
      planetDescribtion: 'Earth: Our Blue Marble',
      planetDetails:
          "Earth is the only known planet "
          "in the universe that supports life. Its unique combination "
          "of factors, including liquid water, a breathable atmosphere, "
          "and a suitable distance from the Sun, has created the ideal conditions "
          "for the development of complex organisms. Earth's magnetic field protects "
          "it from harmful solar radiation, and its "
          "atmosphere helps to regulate temperature and weather patterns.",
    ),
    DetailsData(
      planetName: 'Mars',
      imagePath: Image3dApp.mars,
      numbersList: [
        '227943824',
        '24.62',
        '1.88',
        '3389.5',
        '6.39 × 10²³',
        '3.71',
        '1.45 × 10⁸',
      ],
      planetDescribtion: 'Mars: The Red Planet',
      planetDetails:
          "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface.",
    ),
    DetailsData(
      planetName: 'Jupiter',
      imagePath: Image3dApp.jupiter,
      numbersList: [
        '778547669',
        '9.92',
        '11.86',
        '69911',
        '1.898 × 10²⁷',
        '24.79',
        '6.21 × 10¹⁵',
      ],
      planetDescribtion: 'Jupiter: The Gas Giant',
      planetDetails:
          "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.",
    ),
    DetailsData(
      planetName: 'Saturn',
      imagePath: Image3dApp.saturn,
      numbersList: [
        '1426666422',
        '10.66',
        '29.46',
        '58232',
        '5.683 × 10²⁶',
        '10.44',
        '4.27 × 10¹⁵',
      ],
      planetDescribtion: "Saturn: The Ringed Planet",
      planetDetails:
          "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.",
    ),
    DetailsData(
      planetName: 'Uranus',
      imagePath: Image3dApp.uranus,
      numbersList: [
        '2870990000',
        '17.24',
        '84.01',
        '25362',
        '8.681 × 10²⁵',
        '8.69',
        '8.1 × 10¹⁵',
      ],
      planetDescribtion: "Uranus: The Tilted Planet",
      planetDetails:
          "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.",
    ),
    DetailsData(
      planetName: 'Neptune',
      imagePath: Image3dApp.neptune,
      numbersList: [
        '4498252900',
        '16.11',
        '164.8',
        '24622',
        '1.024 × 10²⁶',
        '11.15',
        '7.65 × 10¹⁵',
      ],
      planetDescribtion: "Neptune: The Distant World",
      planetDetails:
          "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.",
    ),
  ];
  List<PlanetModel> planetsList = [
    PlanetModel(imagePath: ImageApp.sun, planetName: 'Sun'),
    PlanetModel(imagePath: ImageApp.mercury, planetName: 'Mercury'),
    PlanetModel(imagePath: ImageApp.venus, planetName: 'Venus'),
    PlanetModel(imagePath: ImageApp.earth, planetName: 'Earth'),
    PlanetModel(imagePath: ImageApp.mars, planetName: 'Mars'),
    PlanetModel(imagePath: ImageApp.jupiter, planetName: 'Jupiter'),
    PlanetModel(imagePath: ImageApp.saturn, planetName: 'Saturn'),
    PlanetModel(imagePath: ImageApp.uranus, planetName: 'Uranus'),
    PlanetModel(imagePath: ImageApp.neptune, planetName: 'Neptune'),
  ];

  PageController _pageController = PageController(initialPage: 3);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,

      children: [
        Image.asset(
          ImageApp.homeBackground,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        PageView.builder(
          physics: NeverScrollableScrollPhysics(),
          controller: _pageController,
          itemBuilder: (context, index) => ExplorePlanet(
            showDetails: () {
              Navigator.of(context).pushNamed(
                PlanetDetails.routName,
                arguments: planetDetailsList[index],
              );
            },
            previousPage: () {
              _pageController.previousPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.ease,
              );
            },
            nextPage: () {
              _pageController.nextPage(
                duration: Duration(milliseconds: 500),
                curve: Curves.ease,
              );
            },
            imagePath: planetsList[index].imagePath,
            planetName: planetsList[index].planetName,
          ),
          itemCount: planetsList.length,
        ),
      ],
    );
  }
}
