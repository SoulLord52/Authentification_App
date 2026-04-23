import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';

import '../services/ApiService.dart';
import 'LoginState.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  Future<void> login({required String username, password}) async {
    emit(LoginLoadingState());
    try {
       ApiService.login(
          username: username, password: password,);
      emit(LoginSuccessful());
    } catch (e) {
      HapticFeedback.vibrate();
      emit(LoginErrorState(errorText: e.toString()));
    }
  }
}