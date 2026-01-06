import 'package:dartz/dartz.dart';
import 'package:news_app/core/error/failure.dart';
import 'package:news_app/features/news_list/domain/entity/article.dart';

abstract class NewsRepository {
  Future<Either<Failure, List<Article>>> getAllNews();
}