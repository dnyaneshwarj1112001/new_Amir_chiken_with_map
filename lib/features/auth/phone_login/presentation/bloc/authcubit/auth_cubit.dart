import 'package:bloc/bloc.dart';
import 'package:meatzo/features/auth/phone_login/domain/usecase/login_with_phoneUsecase.dart';
import 'package:meatzo/features/auth/phone_login/presentation/bloc/authcubit/auth_state.dart';

class AuthCubit extends Cubit<LoginWithPhoneState> {
  final LoginWithPhoneusecase loginWithPhoneusecase;
  AuthCubit(this.loginWithPhoneusecase) : super(LoginWithPhonneInical());

  Future<void> sendOtp(String mobileNumber) async {
    emit(LoginWithPhoneLoading());
    final result = await loginWithPhoneusecase(
        Loginwithphoneparams(mobileNumber: mobileNumber));
    result.fold((failuer) => LogInWithPhoneError(failuer.message),
        (otpResponce) => emit(LogInWithPhoneSuccess(otpResponse: otpResponce)));

  }
}
