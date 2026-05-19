import 'package:flutter/material.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';

class NewsDetailContent extends StatelessWidget {
  const NewsDetailContent({super.key, required this.article});

  final NewsArticleModel article;

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _NewsImage(article: article),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _NewsMeta(article: article),
                const SizedBox(height: 14),
                Text(
                  article.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 20),
                _NewsSection(title: 'Описание', text: article.description),
                _NewsSection(title: 'Полный текст', text: article.content),
                _NewsSection(title: 'Источник', text: article.url),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsImage extends StatelessWidget {
  const _NewsImage({required this.article});

  final NewsArticleModel article;

  @override
  Widget build(BuildContext context) {
    if (article.urlToImage.isEmpty) {
      return const SizedBox(
        height: 220,
        child: ColoredBox(
          color: Color(0xFFE6E8EF),
          child: Center(child: Icon(Icons.image_not_supported, size: 40)),
        ),
      );
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Hero(
        tag: article,
        child: Image.network(
          article.urlToImage,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const ColoredBox(
            color: Color(0xFFE6E8EF),
            child: Center(child: Icon(Icons.image_not_supported, size: 40)),
          ),
        ),
      ),
    );
  }
}

class _NewsMeta extends StatelessWidget {
  const _NewsMeta({required this.article});

  final NewsArticleModel article;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _MetaChip(icon: Icons.person_outline, text: article.author),
        _MetaChip(icon: Icons.schedule, text: article.publishedAt),
        if (article.url.isNotEmpty)
          Text(
            Uri.tryParse(article.url)?.host ?? article.url,
            style: textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width - 40,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsSection extends StatelessWidget {
  const _NewsSection({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();

    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(text, style: textTheme.bodyLarge?.copyWith(height: 1.45)),
        ],
      ),
    );
  }
}