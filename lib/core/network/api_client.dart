import 'package:meatzo/features/home/data/models/homemodel/homemodel.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:meatzo/features/auth/phone_login/data/models/otp_response_model.dart';
import 'package:meatzo/features/auth/phone_login/data/models/verify_Otp_ResponseModel.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST("login")
  Future<OtpResponseModel> login(@Body() Map<String, dynamic> body);

  @POST("/verify-otp")
  Future<VerifyOtpResponseModel> verifyOtp(@Body() Map<String, dynamic> body);

  @GET("/home")
  Future<Homemodel> home(@Header("Authorization") String token);
}
