import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';
import 'package:meatzo/features/home/domain/repositories/getHomedataRepository.dart';

class GetHomeDataUsecase {
  final Gethomedatarepository repository;
  GetHomeDataUsecase(this.repository);

  Future<Either<Failure, HomeEntity>> call() async {
    return await repository.getHomedata();
  }
}
