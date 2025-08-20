import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/constants/app_colors.dart';

class WelcomeViewBody extends StatelessWidget {
  const WelcomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset("assets/images/Avatar.png", width: 388, height: 400),
          SizedBox(height: 10),
          Text(
            "Watch movies in \n   Virtual Reality",
            style: TextStyle(
              color:AppColors.whiteColor,
              fontSize: 37,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30),
          Text(
            "Download and watch \n   wherever you are",
            style: TextStyle(
              color: AppColors.greyColor,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              context.go("/register");
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lightPinkColor,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 8,
              shadowColor:  AppColors.lightPinkColor
            ),
            child: const Text(
              'Sign Up',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
