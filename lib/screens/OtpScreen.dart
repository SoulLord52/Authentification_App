import 'package:authapi/cubit/OtpCubit.dart';
import 'package:authapi/cubit/OtpState.dart';
import 'package:authapi/screens/HomeScreen.dart';
import 'package:authapi/widgets/AppButonWIdget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:toastification/toastification.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.email});
  final String email;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();
  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<OtpCubit, OtpState>(
        listener: (context, state) {
        if (state is OtpLoadingState) {
          Center(child: CircularProgressIndicator(),);
        }else if (state is AuthentificatedState) {
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomeScreen()), (_) => false);
        } else if (state is OtpErrorState) {
          Navigator.pop(context);
          toastification.show(type: ToastificationType.error,title: Text(state.errorText));
        }
        },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Verify Your Account",
                  style: GoogleFonts.workSans(
                    fontSize: 24,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "We've sent a 4-digit code to your email.\n    Please enter it below to continue.",
                  style: GoogleFonts.workSans(fontSize: 20, color: Colors.grey),
                ),
                SizedBox(height: 10,),
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      SizedBox(height: 25,),
                      Pinput(
                        controller: otpController,
                        length: 6,
                        defaultPinTheme: PinTheme(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey),
                          ),
                        ),
                        focusedPinTheme: PinTheme(
                          height: 60,
                          width: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.green),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextButton(
                        onPressed: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(builder: (context) => HomeScreen()),
                          // );
                        },
                        child: Text(
                          "Don't receive a code?",
                          style: GoogleFonts.workSans(
                            color: Colors.grey,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      SizedBox(height: 50,),
                      AppButton(
                        text: "Verify & Continue →",
                        onPressed: () {
                          context.read<OtpCubit>().cofirmCode(email: widget.email, code: otpController.text);
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15,),
                Text(
                  "Secure Verification",
                  style: GoogleFonts.workSans(fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10,),
                Text(
                  "By verifying, you confirm access to the email provided\nduring registration. Standard data rates may apply.",
                  style: GoogleFonts.workSans(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ),
      ),
    );
  }
}
