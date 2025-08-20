import 'package:flutter/material.dart';
import 'package:movies_app/features/authentication/presentaion/views/widgets/custom_otp_number.dart';

class OtpViewBody extends StatelessWidget {
  const OtpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset("assets/images/Avatar.png", width: 150, height: 180),
          Text(
            "F i l m a k ",
            style: TextStyle(
              color: Colors.purple[100],
              fontSize: 37,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            "Discover  .   Watch  .   Enjoy",
            style: TextStyle(color: const Color.fromRGBO(193, 186, 186, 1)),
          ),
          SizedBox(height: 30),
          Container(
            height: 5,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple, Color(0xFF09FACA)], 
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30),
            child: Column(
              children: [
                Text(
                  "Enter your otp  number",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "We will send you a verification code",
                  style: TextStyle(
                    color: const Color.fromRGBO(193, 186, 186, 1),
                  ),
                ),
                SizedBox(height: 80),
                CustomOtpNumber(),
                SizedBox(height: 20),
                 Text(
                  "re_send code",
                  style: TextStyle(
                    color: const Color.fromRGBO(193, 186, 186, 1),
                  ),
                ),
                     SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF35B8).withOpacity(0.3),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 8,
                    shadowColor: Color(0xFFFF35B8).withOpacity(0.6),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
