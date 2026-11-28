import 'package:equatable/equatable.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';

abstract class GetHomeDataState extends Equatable {
  GetHomeDataState();
  @override
  List<Object?> get props => [];
}

class HomeresponseInicialState extends GetHomeDataState {
  HomeresponseInicialState();
}

class HomeresponseLoading extends GetHomeDataState {
  HomeresponseLoading();
}

class HomeresponseLoadingSucess extends GetHomeDataState {
  final HomeEntity homeEntity;
  HomeresponseLoadingSucess(this.homeEntity);
  @override
  List<Object?> get props => [homeEntity];
}

class HomeresponseLoadingFailuer extends GetHomeDataState {
  final String error;
  final int? statusCode;
  HomeresponseLoadingFailuer({required this.error, this.statusCode});
  @override
  List<Object?> get props => [error, statusCode];
}
