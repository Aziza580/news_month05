import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/features/news/data/entities/news_article_entity.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';
import 'package:lesson01_month05_news/features/news/domain/repo/news_repository.dart';

@injectable
class PagingNewsUseCases {
  const PagingNewsUseCases({required this.repository});

  final NewsRepository repository;

  Future<NewsResponseEntity> call({required int pageSize, required int page}) {
    return repository.getNewsPaging(pageSize: pageSize, page: page);
  }
}