import 'package:dio/dio.dart';
import 'package:news_app/config/api_constatns.dart';

class ApiClient {
  final Dio dio;
  ApiClient({ required this.dio}){
    dio
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = const Duration(milliseconds: 5000)
      ..options.receiveTimeout = const Duration(milliseconds: 3000)
      ..options.headers = {
        'Content-Type' : 'application/json',
        'Accept' : 'application/json'
      };
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler){
          options.queryParameters['apiKey'] = ApiConstants.apiKey;
          return handler.next(options);
        },
        onResponse: (response, handler){
          return handler.next(response);
        },
        onError: (error, handler){
          return handler.next(error);
        }
      )
    );
  }

  Future<Response> get(
    String path,{
      Map<String, dynamic>? queryParams
    }
  ) async {
    try{
      final response = await dio.get(path, queryParameters: queryParams);
      return response;
    }catch(e){
      rethrow;
    }
  }
}