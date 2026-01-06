import 'package:equatable/equatable.dart';
import 'package:news_app/features/news_list/domain/entity/source.dart';

class Article extends Equatable{
    final String? author;
    final String title;
    final String? description;
    final String url;
    final String? urlToImage;
    final DateTime publishedAt;
    final String? content;
    final Source source;

    Article({
        this.author,
        required this.title,
        this.description,
        required this.url,
        this.urlToImage,
        required this.publishedAt,
        this.content,
        required this.source,
    });

    @override
    List<Object?> get props => [title, url, publishedAt, source];
}