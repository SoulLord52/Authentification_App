abstract class OtpState {}

class OtpInitialState extends OtpState {}
class OtpLoadingState extends OtpState {}
class OtpErrorState extends OtpState {
  final String errorText;
  OtpErrorState({required this.errorText});
}
class AuthentificatedState extends OtpState {}