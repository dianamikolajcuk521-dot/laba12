import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: "https://laba12diyana.requestcatcher.com/",
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
  ));

  Future<Response> sendLogin(String email, String password) {
    return _dio.post("/login", data: {
      "email": email,
      "password": password,
    });
  }

  Future<Response> sendSignUp(String name, String email, String password) {
    return _dio.post("/signup", data: {
      "name": name,
      "email": email,
      "password": password,
    });
  }

  Future<Response> sendReset(String email) {
    return _dio.post("/reset", data: {
      "email": email,
    });
  }
}
