import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final int? statuscode;

  const Failure({required this.message, this.statuscode});

  @override
  List<Object?> get props => [message, statuscode];
}

// 500, 404 ya server side errors ke liye
class ServerFailure extends Failure {
  const ServerFailure(
      {super.message = 'Server error occurred, please try again.',
      super.statuscode});
}

// Internet connection na hone par
class NetworkFailure extends Failure {
  const NetworkFailure(
      {super.message = 'No internet connection. Please check your network.'});
}

// SharedPreferences ya Hive read/write fail hone par
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Failed to load local cached data.'});
}

// Validation ya custom errors ke liye
class AuthFailure extends Failure {
  const AuthFailure({required super.message});
}
