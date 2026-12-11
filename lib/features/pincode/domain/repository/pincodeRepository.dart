import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';

abstract class Pincoderepository {
  Future<Either<Failure, String?>> getSevedPincode();
  Future<Either<Failure, String>> updatePincodeincode(String pincode);
}
