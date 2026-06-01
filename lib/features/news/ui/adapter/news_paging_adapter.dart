import 'package:injectable/injectable.dart';
//import 'package:lesson01_month05_news/core/util/utils.dart';
import 'package:lesson01_month05_news/features/news/data/entities/news_article_entity.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';
import 'package:lesson01_month05_news/features/news/domain/usacases/paging_news_use_cases.dart';
import 'package:paging_view/paging_view.dart';

@injectable
class NewsPagingAdapter extends DataSource<int, NewsArticleModel> {
  NewsPagingAdapter({required this.pagingNewsUseCases});

  static const int pageSize = 20;
  static const int firstPage = 1;

  final PagingNewsUseCases pagingNewsUseCases;

  @override
  Future<LoadResult<int, NewsArticleModel>> load(LoadAction<int> action) async {
    return switch (action) {
      Refresh() => _fetchData(firstPage),
      Append(:final key) => _fetchData(key),
      Prepend() => None(),
    };
  }

  Future<LoadResult<int, NewsArticleModel>> _fetchData(int page) async {
    // получение данных из бэкенда

    try {
      final NewsResponseEntity newsPage = await pagingNewsUseCases(
        page: page,
        pageSize: pageSize,
        search: 'news',
      );

      // копим количество загруженных элементов
      final int loadedCount =
          ((page - 1) * pageSize) + (newsPage.articles?.length ?? 0);

      final bool hasMore =
          newsPage.articles != null &&
          newsPage.articles!.isNotEmpty &&
          page < 5 &&
          loadedCount < (newsPage.totalResults ?? 0);

      int? nextPage;

      if (hasMore) {
        nextPage = page + 1;
      }

      return Success(
        page: PageData(
          data: newsPage.articles?.map((e) => e.transform()).toList() ?? [],
          appendKey: nextPage,
        ),
      );
    } catch (error) {
      return Failure(error: error);
    }
  }
}