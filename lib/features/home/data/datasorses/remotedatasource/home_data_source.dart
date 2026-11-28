import 'package:dio/dio.dart';
import 'package:meatzo/core/errror/exeptions/exeptions.dart';
import 'package:meatzo/core/network/api_client.dart';
import 'package:meatzo/features/home/data/models/homemodel/homemodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class HomeDataSource {
  Future<Homemodel> gethomedata();
}

class HomeDataSourceImpl implements HomeDataSource {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  HomeDataSourceImpl(this.apiClient, this.sharedPreferences);
  @override
  Future<Homemodel> gethomedata() async {
    try {
      final token = sharedPreferences.getString('auth_token') ?? '';
      print("DEBUG TOKEN FROM PREFS: '$token'");
      return await apiClient.home("Bearer $token");
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      final errorMessage =
          e.response?.data['message'] ?? e.message ?? "ServerError";
      throw ServerException(errorMessage, statusCode);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
