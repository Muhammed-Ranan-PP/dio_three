import 'package:dio_three/api_event.dart';
import 'package:dio_three/api_service.dart';
import 'package:dio_three/api_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ApiBloc extends Bloc<ApiEvent, ApiState> {
  final ApiService apiService;
  ApiBloc(this.apiService) : super(ApiInitial()) {
    on<FetchApi>((event, emit) async {
      emit(ApiLoading());
      try {
        final paths = await apiService.fetchApi();
        emit(ApiLoaded(paths));
      } catch (e) {
        emit(ApiError(e.toString()));
      }
    });
  }
}
