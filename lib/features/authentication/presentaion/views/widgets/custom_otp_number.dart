import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

class CustomOtpNumber extends StatefulWidget {
  const CustomOtpNumber({super.key});

  @override
  State<CustomOtpNumber> createState() => _MyHomePageState();
}

void _hideKeyboard() {
  SystemChannels.textInput.invokeMethod('TextInput.hide');
}

class _MyHomePageState extends State<CustomOtpNumber> {
  final _otpPinFieldController = GlobalKey<OtpPinFieldState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _hideKeyboard(),
      child: OtpPinField(
        key: _otpPinFieldController,

        autoFillEnable: true,

        textInputAction: TextInputAction.done,

        onSubmit: (text) {
          debugPrint('Entered pin is $text');
        },
        onChange: (text) {
          debugPrint('Enter on change pin is $text');
        },
        onCodeChanged: (code) {
          debugPrint('onCodeChanged  is $code');
        },

        otpPinFieldStyle:  OtpPinFieldStyle(
          showHintText: true,

          activeFieldBorderGradient: LinearGradient(
            colors: [Colors.white,Colors.purple],
          ),
          filledFieldBorderGradient: LinearGradient(
            colors: [Colors.white,Colors.purple],
          ),
          defaultFieldBorderGradient: LinearGradient(
            colors: [Colors.white,Colors.white],
          ),
          fieldBorderWidth: 3,
        ),
        maxLength: 4,

        showCursor: true,

        cursorColor: Colors.indigo,

        upperChild: const Column(
          children: [
            SizedBox(height: 30),
            Icon(Icons.flutter_dash_outlined, size: 150),
            SizedBox(height: 20),
          ],
        ),

        cursorWidth: 3,

        mainAxisAlignment: MainAxisAlignment.center,

        otpPinFieldDecoration: OtpPinFieldDecoration.defaultPinBoxDecoration,
      ),
    );
  }
}
