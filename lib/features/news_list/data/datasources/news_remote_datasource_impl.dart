import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:news_app/config/api_constatns.dart';
import 'package:news_app/core/error/app_exception.dart';
import 'package:news_app/core/network/api_client.dart';
import 'package:news_app/features/news_list/data/datasources/news_remote_datasource.dart';
import 'package:news_app/features/news_list/data/models/article_model.dart';
import 'package:news_app/features/news_list/data/models/news_response_model.dart';

class NewsRemoteDatasourceImpl extends NewsRemoteDatasource{
  final ApiClient apiClient;
  NewsRemoteDatasourceImpl({required this.apiClient});

  @override
  Future<List<ArticleModel>> getEveryNews() async {
    try{
      final response = await apiClient.get(
        ApiConstants.everything,
        queryParams: {
          'q': 'technology',
          'sortBy': 'publishedAt',
          'apiKey': ApiConstants.apiKey,
        });
      if(response.statusCode == 200){
        final newsResponse = NewsResponseModel.fromJson(response.data);
        return newsResponse.articles;
      }else{
        throw ServerException("Server error");
      }
    } on DioException catch(e){
      throw NetworkException("Network error: ${e.message}");
    } catch(e){
      throw ServerException(e.toString());
    }
  }
}