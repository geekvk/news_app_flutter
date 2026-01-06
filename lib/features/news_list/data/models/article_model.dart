import 'package:news_app/features/news_list/data/models/source_model.dart';
import 'package:news_app/features/news_list/domain/entity/article.dart';
import 'package:news_app/features/news_list/domain/entity/source.dart';

class ArticleModel extends Article{
  ArticleModel({
    required String title,
    required String description,
    required String url,
    required String urlToImage,
    required DateTime publishedAt,
    required String content,
    required Source source,
  }) : super(
          title: title,
          description: description,
          url: url,
          urlToImage: urlToImage,
          publishedAt: publishedAt,
          content: content,
          source: source,
        );

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      publishedAt: json['publishedAt'] != null ? DateTime.parse(json['publishedAt']) : DateTime.now(),
      content: json['content'] ?? '',
      source: SourceModel.fromJson(json['source'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt.toIso8601String(),
      'content': content,
      'source' : (source as SourceModel).toJson()//source is SourceModel ? (source as SourceModel).toJson() : {'id' : source.id, 'name' : source.name},
    };
  }
  Article toEntity() {
    return Article(
      title: title,
      description: description,
      url: url,
      urlToImage: urlToImage,
      publishedAt: publishedAt,
      content: content,
      source: (source as SourceModel).toEntity(),
    );
  }
}