import 'package:dartz/dartz.dart';
import 'package:news_app/core/error/app_exception.dart';
import 'package:news_app/core/error/failure.dart';
import 'package:news_app/features/news_list/data/datasources/news_remote_datasource.dart';
import 'package:news_app/features/news_list/domain/entity/article.dart';
import 'package:news_app/features/news_list/domain/repository/news_repository.dart';

class NewsRepositoryImpl extends NewsRepository{
  final NewsRemoteDatasource remoteDatasource;

  NewsRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Either<Failure, List<Article>>> getAllNews() async {
    try{
      final news = await remoteDatasource.getEveryNews();
      return Right(news);
    }on ServerException catch(e){
      return Left(ServerFailure(e.message));
    }catch(e) {
      return Left(ServerFailure(e.toString()));
    }
  }

}