import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson01_month05_news/features/news/domain/blocFavourite/favourite_bloc.dart';

import '../../domain/models/news_article_model.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.article});

  final NewsArticleModel article;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    /*Это нужно, чтобы текст автоматически подстраивался под тему приложения.
    Например: titleMedium, bodySmall, bodyMedium
    */
    return BlocProvider(
      create: (context) => FavouriteBloc(),
      child: InkWell(
        child: Card(
          clipBehavior: Clip.antiAlias,
          /* Обрезает содержимое по границам карточки.
                Нужно, чтобы изображение не вылезало за края. Clip.antiAlias
                Делает края более сглаженными и красивыми. */
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (article
                  .urlToImage
                  .isNotEmpty) //если ссылка на изображение НЕ пустая, тогда показать картинку.
                AspectRatio(
                  //Виджет задает пропорции
                  aspectRatio: 3 / 4, // ширина / высота
                  //aspectRatio: 16 / 9, //Соотношение ширины к высоте = 16:9. Картинка будет как у YouTube-видео.
                  child: BlocBuilder<FavouriteBloc, FavouriteState>(
                    buildWhen: (previous, current) {
                      return previous.isFavorite != current.isFavorite;
                    },
                    builder: (context, state) {
                      return Stack(
                        children: [
                          Image.network(
                            article.urlToImage,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const ColoredBox(
                              /*Если картинка не загрузилась — показываем другой виджет.
                                              (_, _, _)
                                              Это параметры ошибки, которые нам не нужны.
                                              Обычно там: context, error, stackTrace.
                                              Подчеркивание _ означает: "я не использую этот параметр" */
                              color: Color(0xFFE6E8EF),
                              child: Center(
                                child: Icon(Icons.image_not_supported),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: IconButton(
                              onPressed: () {
                                context.read<FavouriteBloc>().add(
                                  ToggleFavoriteEvent(!state.isFavorite),
                                );
                              },
                              icon: state.isFavorite
                                  ? const Icon(
                                      Icons.favorite,
                                      color: Colors.red,
                                      size: 28,
                                    )
                                  : const Icon(
                                      Icons.favorite_border,
                                      color: Colors.red,
                                      size: 28,
                                    ),
                            ),
                          ),
                        ],
                      );
                    },
                  ), //
                ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      article.description,
                      maxLines: 1, //Максимум 3 строки
                      overflow: TextOverflow
                          .ellipsis, //Если текст длиннее: показываются ...
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            article.author,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          article.publishedAt,
                          style: TextStyle(fontSize: 10), //textTheme.bodySmall
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ), //
      ),
    );
  }
}
