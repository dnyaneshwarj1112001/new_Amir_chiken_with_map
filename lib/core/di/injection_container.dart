import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:meatzo/core/network/api_client.dart';
import 'package:meatzo/core/network/dio_client.dart';
import 'package:meatzo/features/auth/phone_login/data/dataSources/auth_remote_data_source.dart';
import 'package:meatzo/features/auth/phone_login/data/repositories/auth_repository_impl.dart';
import 'package:meatzo/features/auth/phone_login/domain/repository/auth_repository.dart';
import 'package:meatzo/features/auth/phone_login/domain/usecase/login_with_phoneUsecase.dart';
import 'package:meatzo/features/auth/phone_login/domain/usecase/verify_otp_usecase.dart';
import 'package:meatzo/features/auth/phone_login/presentation/bloc/authcubit/auth_cubit.dart';
import 'package:meatzo/features/auth/phone_login/presentation/bloc/otp_verification_cubit.dart';
import 'package:meatzo/features/home/data/datasorses/remotedatasource/home_data_source.dart';
import 'package:meatzo/features/home/data/repositories/GethomedatarepositoryImpl.dart';
import 'package:meatzo/features/home/domain/repositories/getHomedataRepository.dart';
import 'package:meatzo/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:meatzo/features/home/presentation/bloc/get_home_data_cubit.dart';
import 'package:meatzo/features/pincode/data/datasorce/PincodeLocalDataSource.dart';
import 'package:meatzo/features/pincode/data/repository/pincodeRepositoryImpl.dart';
import 'package:meatzo/features/pincode/domain/repository/pincodeRepository.dart';
import 'package:meatzo/features/pincode/domain/usecase/get_pin_code_Use_Case.dart';
import 'package:meatzo/features/pincode/presentation/bloc/cubit/pincode_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> initdependancies() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  sl.registerLazySingleton<Dio>(() => DioClient.dio);
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl<Dio>()));

  //DataSource
  sl.registerLazySingleton<PincodeLocalDataSource>(
      () => sl<PincodeLocalDataSourceImpl>());
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl<ApiClient>()));

  sl.registerLazySingleton<HomeDataSource>(
      () => HomeDataSourceImpl(sl<ApiClient>(), sl<SharedPreferences>()));

  // repositories
  sl.registerLazySingleton<PincodeLocalDataSourceImpl>(
      () => PincodeLocalDataSourceImpl(sl<SharedPreferences>()));
  sl.registerLazySingleton<Pincoderepository>(
      () => PincoderepositoryImpl(sl<PincodeLocalDataSource>()));
  sl.registerLazySingleton<Authrepository>(
      () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()));

  sl.registerLazySingleton<Gethomedatarepository>(
      () => Gethomedatarepositoryimpl(sl<HomeDataSource>()));

  //usecase
  sl.registerLazySingleton<GetPinCodeUseCase>(
      () => GetPinCodeUseCase(sl<Pincoderepository>()));
  sl.registerLazySingleton<LoginWithPhoneusecase>(
      () => LoginWithPhoneusecase(sl<Authrepository>()));

  sl.registerLazySingleton<VerifyOtpUseCase>(
      () => VerifyOtpUseCase(sl<Authrepository>()));

  sl.registerLazySingleton<GetHomeDataUsecase>(
      () => GetHomeDataUsecase(sl<Gethomedatarepository>()));
  // cubit bloc
  sl.registerFactory<PincodeCubit>(() => PincodeCubit(sl<GetPinCodeUseCase>()));
  sl.registerFactory<GetHomeDataCubit>(
      () => GetHomeDataCubit(sl<GetHomeDataUsecase>()));
  sl.registerFactory<AuthCubit>(
      () => AuthCubit(LoginWithPhoneusecase(sl<Authrepository>())));

  sl.registerFactory<OtpVerificationCubit>(
      () => OtpVerificationCubit(VerifyOtpUseCase(sl<Authrepository>())));
}
