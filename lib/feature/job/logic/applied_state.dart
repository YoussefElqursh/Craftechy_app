part of 'applied_cubit.dart';

abstract class AppliedState {}

class AppliedInitial extends AppliedState {}

class AppliedLoading extends AppliedState {}

class AppliedLoaded extends AppliedState {
  final List<ApplyModel> applies;
  AppliedLoaded(this.applies);
}

class AppliedError extends AppliedState {
  final String message;
  AppliedError(this.message);
}