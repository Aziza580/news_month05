import 'package:lesson01_month05_news/features/news/data/entities/news_article_entity.dart';

abstract class NewsRemoteDataSource {

  Future<List<NewsArticleEntity>> getNews(String search);
}