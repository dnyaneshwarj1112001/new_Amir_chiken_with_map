import 'package:fpdart/fpdart.dart';
import 'package:meatzo/core/errror/failuers.dart';

import 'package:meatzo/features/home/domain/entities/homeEntities.dart';

abstract class Gethomedatarepository {
  Future<Either<Failure, HomeEntity>> getHomedata();
}
