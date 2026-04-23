import 'package:authapi/cubit/OtpState.dart';
import 'package:authapi/services/ApiService.dart';
import 'package:bloc/bloc.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpInitialState());

  Future<void> cofirmCode ({required String email, required String code,}) async {
    emit(OtpLoadingState());
    try {
    await ApiService.otpConfirm(email: email, code: code);
    emit(AuthentificatedState());
    } catch (e) {
    emit(OtpErrorState(errorText: e.toString()));
    }
  }
}