import 'dart:ui';

import 'package:flutter/cupertino.dart';

class GradientsHelper {
  GradientsHelper._();

  static const iconGradients = LinearGradient(
      colors: [Color(0xffA0DAFB), Color(0xff0A8ED9)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter);

  static const listGradients = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      const Color.fromRGBO(13, 13, 13, 0), // rgba(13,13,13,0)
      const Color.fromRGBO(0, 0, 0, 0.8), // rgba(0,0,0,0.8)
    ],
    stops: [
      0.01,
      1.0,
    ],
  );

  static const detailListGradients = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.fromRGBO(0, 0, 0, 0.0),  // Transparent top
      Color.fromRGBO(0, 0, 0, 0.85), // Dark from middle
      Color.fromRGBO(0, 0, 0, 0.95), // Even darker at bottom
    ],
    stops: [
      0.0,  // Transparent until middle
      0.5,  // Fade starts at the middle
      1.0,  // Fully black at bottom
    ],
  );

  static const detailButtonGradients = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Color.fromRGBO(255, 255, 255, 1.0), // Fully white
      Color.fromRGBO(255, 255, 255, 0.0), // Fully transparent
    ],
    stops: [
      0.8, // White at the start
      1.0, // Transparent at the end
    ],
  );



}
