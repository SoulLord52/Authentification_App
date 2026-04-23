import 'package:flutter/material.dart';

@immutable
abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginErrorState extends LoginState {
  final String errorText;
  LoginErrorState({
    required this.errorText,
  });
}
class LoginSuccessful extends LoginState {

}

