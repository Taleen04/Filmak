import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_colors.dart';
import 'package:movies_app/core/widgets/background_positions_fill_pages.dart';
import 'package:movies_app/features/authentication/presentaion/views/widgets/register_view_body.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 31, 31, 48),
        body: Stack(
        children: [
          LightColorsPosition(
            firstColor: AppColors.lightGreenColor,
            secondColor: AppColors.transparentColor,
            firstValue: -0.8,
            secondValue: 0.8,
          ),
         LightColorsPosition(
            firstColor: AppColors.lightPinkColor,
            secondColor: AppColors.transparentColor,
            firstValue: 0.8,
            secondValue: -0.8,
          ),
         RegisterViewBody()
        ],
      ),
      ),
    );
  }
}