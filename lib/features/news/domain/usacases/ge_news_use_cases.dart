import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';
import 'package:lesson01_month05_news/features/news/domain/repo/news_repository.dart';

@injectable
class GeNewsUseCases {
  const GeNewsUseCases({required this.repository});

  final NewsRepository repository;

  Future<List<NewsArticleModel>> call(String search) {
    return repository.getNews(search);
  }
}