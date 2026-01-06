part of 'news_bloc.dart';

abstract class NewsState extends Equatable{
  const NewsState();

  @override
  List<Object?> get props => [];
}

class NewsInitial extends NewsState{
  const NewsInitial();

}
class NewsLoading extends NewsState{
  const NewsLoading();
}
class NewsLoaded extends NewsState{
  final List<Article> newsList;
  const NewsLoaded(this.newsList);

  @override
  List<Object?> get props => [newsList];
}
class NewsError extends NewsState{
  final String message;
  const NewsError(this.message);

  @override
  List<Object?> get props => [message];
}