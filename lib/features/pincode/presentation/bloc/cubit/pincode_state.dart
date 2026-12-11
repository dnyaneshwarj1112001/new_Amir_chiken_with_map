part of 'pincode_cubit.dart';

abstract class PincodeState extends Equatable {
  const PincodeState();

  @override
  List<Object> get props => [];
}

final class PincodeInitial extends PincodeState {}

final class PincodeLoadingState extends PincodeState {}

final class PincodeLodedState extends PincodeState {
  final String pincode;
  const PincodeLodedState(this.pincode);
}

final class PincodeLoadingErrorState extends PincodeState {
  String errorMessage;
  PincodeLoadingErrorState(this.errorMessage);
}

final class PincodeRequiredState extends PincodeState {}
