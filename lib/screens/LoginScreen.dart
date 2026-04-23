import 'package:authapi/cubit/LoginCubit.dart';
import 'package:authapi/screens/HomeScreen.dart';
import 'package:authapi/screens/SignUpScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toastification/toastification.dart';
import '../cubit/LoginState.dart';
import '../widgets/AppButonWIdget.dart';
import '../widgets/CustomInputWidget.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginLoadingState) {
            Center(child: CircularProgressIndicator(),);
          }else if (state is LoginSuccessful) {
            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => HomeScreen()), (_) => false);
          } else if (state is LoginErrorState) {
            Navigator.pop(context);
            toastification.show(type: ToastificationType.error,title: Text(state.errorText));
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(alignment: Alignment.topLeft, child: Text("Hi Fella 🖐️", style: GoogleFonts.workSans(fontSize: 18, color: Colors.black),)),
              SizedBox(height: 5,),
              Align(alignment: Alignment.topLeft, child:Text("Welcome to back", style: GoogleFonts.workSans(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),),),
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
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: CustomInputWidget(
                  controller: usernameController,
                  hintText: 'Enter your username !',
                ),
              ),
              CustomInputWidget(
                controller: passwordController,
                hintText: 'Enter your password !',
              ),
              Align(alignment: Alignment.centerRight,child: TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen()));}, child: Text("Don't have an account?", style: GoogleFonts.workSans(color: Colors.grey, fontSize: 16),))),
              SizedBox(height: 100,),
              AppButton(
                text: 'Login',
                onPressed: () {
                    context.read<LoginCubit>().login(
                       username: usernameController.text,
                       password: passwordController.text,
                     );
                },
              ),
              SizedBox(height: 10,),
            ],
          ),
        ),
      ),
    );
  }
}
