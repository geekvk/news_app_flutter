import 'package:news_app/features/news_list/data/models/article_model.dart';

abstract class NewsRemoteDatasource {
  Future<List<ArticleModel>>getEveryNews();
}