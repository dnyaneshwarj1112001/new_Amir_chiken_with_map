import 'package:fpdart/src/either.dart';
import 'package:meatzo/core/errror/exeptions/exeptions.dart';
import 'package:meatzo/core/errror/failuers.dart';
import 'package:meatzo/features/home/data/datasorses/remotedatasource/home_data_source.dart';
import 'package:meatzo/features/home/data/models/homemodel/homemodel.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';
import 'package:meatzo/features/home/domain/repositories/getHomedataRepository.dart';

class Gethomedatarepositoryimpl implements Gethomedatarepository {
  final HomeDataSource homeDataSource;
  Gethomedatarepositoryimpl(this.homeDataSource);
  @override
  Future<Either<Failure, HomeEntity>> getHomedata() async {
    try {
      final response = await homeDataSource.gethomedata();

      return Right(response.toEntity());
    } on ServerException catch (e) {
      return Left(
        ServerFailure(message: e.message.toString(), statuscode: e.statusCode),
      );
    } catch (e) {
      return Left(ServerFailure(
        message: e.toString(),
      ));
    }
  }
}
