import 'package:dio/dio.dart';
import 'package:dio_three/api_model.dart';

class ApiService {
  final Dio dio = Dio(
    BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'),
  );
  Future<List<ApiModel>> fetchApi() async {
    final response = await dio.get("/posts");
    final List<dynamic> data = response.data;
    return data.map((json) => ApiModel.fromJson(json)).toList();
  }
}
