import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';

abstract class NewsRepository {
  Future<List<NewsArticleModel>> getNews(String search);
}