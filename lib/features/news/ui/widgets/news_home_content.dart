import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson01_month05_news/core/di/service_locator.dart';
import 'package:lesson01_month05_news/features/news/domain/blocFavourite/favourite_bloc.dart';
import 'package:lesson01_month05_news/features/news/domain/models/news_article_model.dart';

class NewsHomeContent extends StatelessWidget {
  const NewsHomeContent({
    super.key,
    required this.articles,
    required this.onArticleTap,
  });

  final List<NewsArticleModel> articles;
  final ValueChanged<NewsArticleModel> onArticleTap;

  @override
  Widget build(BuildContext context) {
    final trending = articles._range(0, 3);
    final newReleases = articles._range(3, 6);
    final selectedForYou = articles._range(6, 9);

    return ListView(
      padding: const EdgeInsets.only(top: 48, bottom: 130),
      children: [
        const _SearchField(),
        const SizedBox(height: 76),
        const _Greeting(),
        const SizedBox(height: 36),
        _SectionDivider(),
        const SizedBox(height: 15),
        _HomeSection(
          title: 'Trending',
          articles: trending,
          cardSize: const Size(111, 174),
          showText: false,
          onArticleTap: onArticleTap,
        ),
        const SizedBox(height: 32),
        _SectionDivider(),
        const SizedBox(height: 15),
        _HomeSection(
          title: 'New releases',
          articles: newReleases,
          cardSize: const Size(80, 126),
          showText: true,
          onArticleTap: onArticleTap,
        ),
        const SizedBox(height: 31),
        _SectionDivider(),
        const SizedBox(height: 15),
        _HomeSection(
          title: 'Selected for you',
          articles: selectedForYou,
          cardSize: const Size(80, 126),
          showText: true,
          onArticleTap: onArticleTap,
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 56),
      child: Container(
        height: 38,
        padding: const EdgeInsets.only(left: 16, right: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFEDEDED),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                cursorColor: const Color(0xFF8F8F8F),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  hintText: 'Search here...',
                  hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: const Color(0xFFB3B3B3),
                    fontSize: 12,
                  ),
                ),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF333333),
                  fontSize: 12,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const IgnorePointer(
              child: Icon(Icons.search, color: Color(0xFFB3B3B3), size: 22),
            ),
          ],
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hi Jorge,',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF2B2B2B),
              fontSize: 24,
              fontWeight: FontWeight.w800,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            "Let's find something new...",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF3F3F3F),
              fontSize: 13,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 56),
      child: Divider(height: 1, thickness: 1, color: Color(0xFFECECEC)),
    );
  }
}

class _HomeSection extends StatelessWidget {
  const _HomeSection({
    required this.title,
    required this.articles,
    required this.cardSize,
    required this.showText,
    required this.onArticleTap,
  });

  final String title;
  final List<NewsArticleModel> articles;
  final Size cardSize;
  final bool showText;
  final ValueChanged<NewsArticleModel> onArticleTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 56),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.black,
              fontSize: 13,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: showText ? 178 : cardSize.height,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 56),
            scrollDirection: Axis.horizontal,
            itemCount: articles.length,
            separatorBuilder: (_, _) => const SizedBox(width: 23),
            itemBuilder: (context, index) {
              final article = articles[index];

              return _NewsCoverCard(
                article: article,
                size: cardSize,
                showText: showText,
                onTap: () => onArticleTap(article),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _NewsCoverCard extends StatelessWidget {
  const _NewsCoverCard({
    required this.article,
    required this.size,
    required this.showText,
    required this.onTap,
  });

  final NewsArticleModel article;
  final Size size;
  final bool showText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FavouriteBloc>(),
      child: SizedBox(
        width: size.width,
        child: InkWell(
          borderRadius: BorderRadius.circular(3),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: article,
                child: BlocBuilder<FavouriteBloc, FavouriteState>(
                  buildWhen: (previous, current) {
                    return previous.isFavorite != current.isFavorite;
                  },
                  builder: (context, state) {
                    return Stack(
                      children: [
                        Container(
                          width: size.width,
                          height: size.height,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6E8EF),
                            borderRadius: BorderRadius.circular(3),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x26000000),
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: _ArticleImage(article: article),
                        ),

                        Positioned(
                          top: 16,
                          right: 16,
                          child: IconButton(
                            onPressed: () {
                              context.read<FavouriteBloc>().add(
                                ToggleFavoriteEvent(!state.isFavorite),
                              );
                            },
                            icon: state.isFavorite
                                ? const Icon(Icons.favorite, color: Colors.red, size: 18)
                                : const Icon(Icons.favorite_border, color: Colors.red, size: 18),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              if (showText) ...[
                const SizedBox(height: 11),
                Text(
                  article.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.black,
                    fontSize: 11,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  article.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF686868),
                    fontSize: 10,
                    height: 1.15,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ArticleImage extends StatelessWidget {
  const _ArticleImage({required this.article});

  final NewsArticleModel article;

  @override
  Widget build(BuildContext context) {
    if (article.urlToImage.isEmpty) {
      return const Center(child: Icon(Icons.image_not_supported, size: 24));
    }

    return Image.network(
      article.urlToImage,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) {
        return const Center(child: Icon(Icons.image_not_supported, size: 24));
      },
    );
  }
}

extension on List<NewsArticleModel> {
  List<NewsArticleModel> _range(int start, int end) {
    if (length <= start) return const [];

    return sublist(start, end > length ? length : end);
  }
}
