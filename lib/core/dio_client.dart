import 'package:dio/dio.dart';

class DioClient{
  Dio dio=Dio(BaseOptions(
    baseUrl: "https://jsonplaceholder.typicode.com",
    connectTimeout: Duration(seconds: 20),
    receiveTimeout: Duration(seconds: 20),
    headers: {"Content-Type": "application/json"},
  ));
  DioClient() {
    dio.interceptors.add(LogInterceptor(responseBody: true));
  }
  Future<Response> get(String path) async {
    return await dio.get(path);
  }
}