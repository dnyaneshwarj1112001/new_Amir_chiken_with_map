import 'package:bloc/bloc.dart';
import 'package:meatzo/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:meatzo/features/home/presentation/bloc/get_home_data_state.dart';

class GetHomeDataCubit extends Cubit<GetHomeDataState> {
  final GetHomeDataUsecase usecase;
  GetHomeDataCubit(this.usecase) : super(HomeresponseInicialState());

  Future<void> gethomedetails() async {
    emit(HomeresponseLoading());
    try {
      final response = await usecase();
      if (isClosed) return;
      response.fold(
          (faild) => emit(HomeresponseLoadingFailuer(
              error: faild.message, statusCode: faild.statuscode)),
          (success) => emit(HomeresponseLoadingSucess(success)));
    } catch (e) {
      if (isClosed) return;
      emit(HomeresponseLoadingFailuer(error: e.toString()));
    }
  }
}
