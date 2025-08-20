import 'package:flutter/material.dart';
import 'package:movies_app/features/authentication/presentaion/views/widgets/welcome_view_body.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color.fromARGB(255, 31, 31, 48),
        body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Color(0xFF09FACA).withOpacity(0.3),
                    Colors.transparent,
                  ],
                  radius: 0.8,
                  center: Alignment(-0.8, 0.8),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    Color(0xFFFF35B8).withOpacity(0.3),
                    Colors.transparent,
                  ],
                  radius: 0.8,
                  center: Alignment(0.8, -0.8),
                ),
              ),
            ),
          ),
         WelcomeViewBody()
        ],
      ),
      ),
    );
  }
}
