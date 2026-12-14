import 'package:dio_three/api_model.dart';

abstract class ApiState {}

class ApiInitial extends ApiState {}

class ApiLoading extends ApiState {}

class ApiLoaded extends ApiState {
  final List<ApiModel> paths;
  ApiLoaded(this.paths);
}

class ApiError extends ApiState {
  final String message;
  ApiError(this.message);
}
