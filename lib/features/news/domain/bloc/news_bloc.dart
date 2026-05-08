import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/features/news/domain/repo/news_repository.dart';

import 'news_event.dart';
import 'news_state.dart';

@injectable
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc({required this.newsRepository}) : super(const NewsInitial()) {
    on<GetNewsEvent>(_getNewsEvent);
  }

  final NewsRepository newsRepository;

  Future<void> _getNewsEvent(
    GetNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    print('EVENT STARTED');
    emit(const NewsLoading());

    try {
      final news = await newsRepository.getNews(event.search);
      print(news.length);
      emit(NewsSuccess(news));
    } catch (error) {
      print(error);
      emit(NewsFailure(error.toString()));
    }
  }
}