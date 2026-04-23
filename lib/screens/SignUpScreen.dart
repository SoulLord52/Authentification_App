import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toastification/toastification.dart';

import '../cubit/RegisterCubit.dart';
import '../cubit/RegisterState.dart';
import '../widgets/AppButonWIdget.dart';
import '../widgets/CustomInputWidget.dart';
import 'OtpScreen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterErrorState) {
            toastification.show(
              type: ToastificationType.error,
              title: Text(state.errorText),
            );
          } else if (state is CodeSentState) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => OtpScreen(email: emailController.text),
              ),
            );
            toastification.show(
              type: ToastificationType.success,
              title: Text('Your code: ${state.code}'),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Hi Fella 🖐️",
                  style: GoogleFonts.workSans(
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Welcome to Remotely.io",
                  style: GoogleFonts.workSans(
                    fontSize: 20,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: Colors.grey, width: 2),
                  fixedSize: Size(480, 55),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(14),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(child: Image.asset("assets/images/Rectangle 115.png"), radius: 20, backgroundColor: Colors.white,),
                    SizedBox(width: 10,),
                    Text(
                      "Login with Google",
                      style: GoogleFonts.workSans(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: Colors.grey, width: 2),
                  fixedSize: Size(480, 55),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(14),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(child: Image.asset("assets/images/image 31.png"), radius: 20, backgroundColor: Colors.white,),
                    SizedBox(width: 10,),
                    Text(
                      "Login with Facebook",
                      style: GoogleFonts.workSans(
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20,),
              CustomInputWidget(
                controller: usernameController,
                hintText: 'Enter your username !',
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: CustomInputWidget(
                  controller: emailController,
                  hintText: 'Enter your email !',
                ),
              ),
              CustomInputWidget(
                controller: passwordController,
                hintText: 'Enter your password !',
              ),
              SizedBox(height: 100),
              AppButton(
                text: 'Login',
                onPressed: () {
                  context.read<RegisterCubit>().register(
                    username: usernameController.text,
                    email: emailController.text,
                    password: passwordController.text,
                  );
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
