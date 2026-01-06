part of 'news_bloc.dart';

abstract class NewsEvent extends Equatable{
  const NewsEvent();

  @override
  List<Object?> get props => [];
}

class FetchAllNews extends NewsEvent{
  const FetchAllNews();

  @override
  List<Object?> get props => [];
}
