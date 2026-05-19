import 'package:flutter/material.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';
import 'package:auto_route/annotations.dart';

@RoutePage()
class NewsDetailPage extends StatefulWidget {
  const NewsDetailPage({super.key, required this.article});

final NewsArticleModel article;

  @override
  State<NewsDetailPage> createState() => _NewsDetailPageState();
}

class _NewsDetailPageState extends State<NewsDetailPage> {

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  if (widget.article
                .urlToImage
                .isNotEmpty) //если ссылка на изображение НЕ пустая, тогда показать картинку.
              AspectRatio(
                //Виджет задает пропорции
                aspectRatio: 3 / 4, // ширина / высота
                //aspectRatio: 16 / 9, //Соотношение ширины к высоте = 16:9. Картинка будет как у YouTube-видео.
                child: Image.network(
                  widget.article.urlToImage,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const ColoredBox(
                    /*Если картинка не загрузилась — показываем другой виджет.
                        (_, _, _)
                        Это параметры ошибки, которые нам не нужны.
                        Обычно там: context, error, stackTrace.
                        Подчеркивание _ означает: "я не использую этот параметр" */
                    color: Color(0xFFE6E8EF),
                    child: Center(child: Icon(Icons.image_not_supported)),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.article.author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)//textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        widget.article.publishedAt,
                        style: TextStyle(fontSize: 15), //textTheme.bodySmall
                      ),
                    ],
                  ),
                  SizedBox(height: 26),
                  Divider(),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.article.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.article.description,
                    //maxLines: 1, //Максимум 3 строки
                    //overflow: TextOverflow.ellipsis, //Если текст длиннее: показываются ...
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Text(
                  //         widget.article.author,
                  //         maxLines: 1,
                  //         overflow: TextOverflow.ellipsis,
                  //         style: textTheme.bodySmall,
                  //       ),
                  //     ),
                  //     const SizedBox(width: 12),
                  //     Text(
                  //       widget.article.publishedAt,
                  //       style: TextStyle(fontSize: 10), //textTheme.bodySmall
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
            SizedBox(height: 50)
                ],
              ),
              ),
            ],
            ),
            ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () {
        Navigator.of(context).popUntil((route) => route.isFirst);
      },
      child: Icon(Icons.arrow_back),
      ),
    );
  }
}
