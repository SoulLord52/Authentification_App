import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';

import '../services/ApiService.dart';
import 'RegisterState.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitialState());

  Future<void> register({required String username, email, password}) async {
    emit(RegisterLoadingState());
    try {
      final result = await ApiService.register(
          email: email, password: password, username: username);
      emit(CodeSentState(code: result));
    } catch (e) {
      HapticFeedback.vibrate();
      emit(RegisterErrorState(errorText: e.toString()));
    }
  }
}