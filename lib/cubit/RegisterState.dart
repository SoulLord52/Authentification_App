import 'package:flutter/material.dart';

@immutable
abstract class RegisterState {}

class RegisterInitialState extends RegisterState {}

class RegisterLoadingState extends RegisterState {}

class RegisterErrorState extends RegisterState {
  final String errorText;
  RegisterErrorState({
    required this.errorText,
  });
}

class CodeSentState extends RegisterState {
  final String code;

  CodeSentState({required this.code});
}