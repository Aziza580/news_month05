import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/features/news/data/data_source/api/news_remote_data_source.dart';
import 'package:lesson01_month05_news/features/news/data/entities/news_article_entity.dart';
import 'package:dio/dio.dart';

abstract final class _ApiPath {
  static const String news =
      "v2/everything"; //?q=football&from=2026-05-02&sortBy=publishedAt
  static const String apiKey = "9941da606ad2474c8a3c60939772cada";
}

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  const NewsRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<NewsArticleEntity>> getNews(search) async {
    // final List<String> names = List.from([]);
    // names.add("John");
    // names.add("John");
    // names.add("John");

    final response = await dio.get(
      _ApiPath.news,
      queryParameters: {
        "apiKey": _ApiPath.apiKey,
        'q' : search.isEmpty ? 'news' : search,
        },
    );
    print(response.data);
    return NewsArticleEntity.fromJsonList(response.data["articles"]);
  }
}

class StringBox {
  final String value;

  StringBox(this.value);
}

class IntBox {
  final int number;

  IntBox(this.number);
}

class Box<T, S> {
  final T value;
  final S description;

  Box(this.value, this.description);
}

void test() {
  IntBox intBox = IntBox(2323);
  intBox = IntBox(1212);

  final StringBox stringBox = StringBox("asdasd");

  final Box<String, int> box1 = Box("text", 2343);
  final Box<int, bool> box2 = Box(234, false);

  final Box box3 = Box("asdasd", 432);
  final Box box4 = Box(3434, 34);
}