import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meatzo/features/pincode/domain/usecase/get_pin_code_Use_Case.dart';

part 'pincode_state.dart';

class PincodeCubit extends Cubit<PincodeState> {
  final GetPinCodeUseCase getPinCodeUseCase;
  PincodeCubit(this.getPinCodeUseCase) : super(PincodeInitial());

  Future<void> getandcheckPincode() async {
    emit(PincodeLoadingState());
    try {
      final response = await getPinCodeUseCase();
      print(response);
      response.fold(
        (failuer) => emit(PincodeLoadingErrorState(failuer.message)),
        (sucess) {
          if (sucess == null && sucess!.isEmpty) {
            emit(PincodeRequiredState());
          }
          emit(PincodeLodedState(sucess.toString()));
        },
      );
    } catch (e) {
      emit(PincodeLoadingErrorState(e.toString()));
    }
  }
}
