import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';
import 'package:meatzo/features/pincode/domain/repository/pincodeRepository.dart';

class GetPinCodeUseCase {
  final Pincoderepository pincoderepository;
  GetPinCodeUseCase(this.pincoderepository);

  Future<Either<Failure, String?>> call() async {
    return await pincoderepository.getSevedPincode();
  }
}
