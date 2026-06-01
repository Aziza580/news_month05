import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';
import 'package:lesson01_month05_news/features/news/data/entities/news_article_entity.dart';


abstract class NewsRepository {
  Future<List<NewsArticleModel>> getNews(String search);
  Future<NewsResponseEntity> getNewsPaging({
    required int pageSize,
    required int page,
    required String search,
  });
}