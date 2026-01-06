import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/features/news_list/domain/entity/article.dart';
import 'package:news_app/features/news_list/domain/usecase/get_all_news_usecase.dart';

import '../../../../core/usecase/use_case.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final GetAllNewsUseCase getAllNewsUseCase;

  NewsBloc({
    required this.getAllNewsUseCase
  }) : super(NewsInitial()) {
    on<FetchAllNews>(_onFetchNews);
  }
  Future<void>_onFetchNews(
      FetchAllNews event,
      Emitter<NewsState> emit
  ) async{
    emit(NewsLoading());
    final result = await getAllNewsUseCase(NoParams());
    result.fold(
        (failure){
          emit(NewsError('Something went wrong'));
        },
        (newsList) {
          emit(NewsLoaded(newsList));
        }
    );
  }
}
