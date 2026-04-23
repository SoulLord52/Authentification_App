import 'package:authapi/cubit/LoginCubit.dart';
import 'package:authapi/cubit/OtpCubit.dart';
import 'package:authapi/screens/HomeScreen.dart';
import 'package:authapi/screens/LoginScreen.dart';
import 'package:authapi/screens/SignUpScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:toastification/toastification.dart';

import '../cubit/RegisterCubit.dart';

void main() async {
 await GetStorage.init();
  runApp(
      MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => RegisterCubit()),
            BlocProvider(create: (context) => OtpCubit()),
            BlocProvider(create: (context) => LoginCubit()),
          ],
  child: const MainApp(),
  )
  ,
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.light(primary: Colors.green),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0XFFCED55B),
              fixedSize: Size(430, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20),
              ),
            ),
          ),
        ),
        debugShowCheckedModeBanner: false,
        home: GetStorage().read('access_token') != null ? HomeScreen() : SignInScreen(),
      ),
    );
  }
}
