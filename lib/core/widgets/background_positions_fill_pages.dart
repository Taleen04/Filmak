import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_colors.dart';

class LightColorsPosition extends StatelessWidget {
   LightColorsPosition({
    super.key,
   required this.firstColor,
   required this.secondColor,
   required this.firstValue,
   required this.secondValue
  });
  Color firstColor;
  Color secondColor;
  double firstValue;
  double secondValue;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
            firstColor,
            secondColor,
            
            ],
            radius: 0.8,
            center: Alignment(firstValue,secondValue),
          ),
        ),
      ),
    );
  }
}
