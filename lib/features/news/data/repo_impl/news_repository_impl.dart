import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/features/news/data/data_source/api/news_remote_data_source.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';
import 'package:lesson01_month05_news/features/news/domain/repo/news_repository.dart';
import 'package:lesson01_month05_news/features/news/data/entities/news_article_entity.dart';

@LazySingleton(as: NewsRepository)
class NewsRepositoryImpl implements NewsRepository {
  const NewsRepositoryImpl({required this.newsRemoteDataSource});

  final NewsRemoteDataSource newsRemoteDataSource;

  @override
  Future<List<NewsArticleModel>> getNews(search) async {
    final result = await newsRemoteDataSource.getNews(search);
    return result.map((entity) => entity.transform()).toList();
  }

  @override
  Future<NewsResponseEntity> getNewsPaging({
    required int pageSize,
    required int page,
    required String search,
  }) async {
    return await newsRemoteDataSource.getNewsPaging(
      pageSize: pageSize,
      page: page,
      search: search,
    );
  }
}
