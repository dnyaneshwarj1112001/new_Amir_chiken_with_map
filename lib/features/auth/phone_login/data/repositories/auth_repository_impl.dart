import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';
import 'package:meatzo/features/auth/phone_login/data/dataSources/auth_remote_data_source.dart';
import 'package:meatzo/features/auth/phone_login/domain/entities/auth_token_entities.dart';
import 'package:meatzo/features/auth/phone_login/domain/entities/userentity.dart';
import 'package:meatzo/features/auth/phone_login/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements Authrepository {
  final AuthRemoteDataSource authRemoteDataSource;
  AuthRepositoryImpl(this.authRemoteDataSource);

  @override
  Future<Either<Failure, OtpResponseEntity>> loginByPhoneNumber(
      String mobileNumber) async {
    try {
      final response =
          await authRemoteDataSource.loginByPhoneNumber(mobileNumber);
      return Right(response);
    } on DioException catch (e) {
      print("DIO ERROR: ${e.type}");
      print("STATUS CODE: ${e.response?.statusCode}");
      print("RESPONSE DATA: ${e.response?.data}");
      print("ERROR MESSAGE: ${e.message}");
      return Left(ServerFailure(
        message: e.response?.data?['message'] ??
            'Server error occurred, please try again.',
      ));
    } catch (e) {
      print("Unkonwn Erroe : $e");
      return left(const ServerFailure(
        message: 'Something went wrong. Please try again.',
      ));
    }
  }

  @override
  Future<Either<Failure, AuthResponseEntity>> verifyOtp(
      String mobileNumer, String otp) async {
    try {
      final response = await authRemoteDataSource.verifyOtp(
          phoneNumber: mobileNumer, otp: otp);

      return Right(response);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
