import 'package:fpdart/src/either.dart';
import 'package:meatzo/core/errror/failuers.dart';
import 'package:meatzo/features/pincode/data/datasorce/PincodeLocalDataSource.dart';
import 'package:meatzo/features/pincode/domain/repository/pincodeRepository.dart';

class PincoderepositoryImpl implements Pincoderepository {
  PincodeLocalDataSource pincodeLocalDataSource;
  PincoderepositoryImpl(this.pincodeLocalDataSource);
  @override
  Future<Either<Failure, String?>> getSevedPincode() async {
    try {
      final pincode = pincodeLocalDataSource.getSavedPincode();
      if (pincode != null && pincode.isNotEmpty) {
        return Right(pincode);
      }
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> updatePincodeincode(String pincode) {
    // TODO: implement updatePincodeincode
    throw UnimplementedError();
  }
}
