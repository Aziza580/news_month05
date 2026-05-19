import 'package:flutter/material.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(26, 58, 26, 130),
              sliver: SliverMainAxisGroup(
                slivers: [
                  const SliverToBoxAdapter(child: _FavoritesTitle()),
                  const SliverToBoxAdapter(child: SizedBox(height: 28)),
                  SliverGrid.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 30,
                          crossAxisSpacing: 28,
                          childAspectRatio: 0.55,
                        ),
                    itemCount: _favorites.length,
                    itemBuilder: (context, index) {
                      return _FavoriteCard(item: _favorites[index]);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoritesTitle extends StatelessWidget {
  const _FavoritesTitle();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Text(
        'My favourites',
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: const Color(0xFF242424),
          fontSize: 26,
          fontWeight: FontWeight.w800,
          height: 1.1,
        ),
      ),
    );
  }
}

class _FavoriteCard extends StatelessWidget {
  const _FavoriteCard({required this.item});

  final _FavoriteItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: item.colors,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x24000000),
                  blurRadius: 9,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  item.coverText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 11),
        Text(
          item.title,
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
          item.author,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: const Color(0xFF686868),
            fontSize: 10,
            height: 1.15,
          ),
        ),
      ],
    );
  }
}

class _FavoriteItem {
  const _FavoriteItem({
    required this.title,
    required this.author,
    required this.coverText,
    required this.colors,
  });

  final String title;
  final String author;
  final String coverText;
  final List<Color> colors;
}

const _favorites = [
  _FavoriteItem(
    title: 'No friend',
    author: 'Behrouz Boochani',
    coverText: 'NO\nFRIEND\nBUT THE\nMOUNTAINS',
    colors: [Color(0xFF10151E), Color(0xFF38475A)],
  ),
  _FavoriteItem(
    title: 'Becoming',
    author: 'Michelle Obama',
    coverText: 'BECOMING',
    colors: [Color(0xFFB7D5D3), Color(0xFF779A9B)],
  ),
  _FavoriteItem(
    title: 'This is going to hurt',
    author: 'Adam Kay',
    coverText: 'THIS IS\nGOING TO\nHURT',
    colors: [Color(0xFF00A8C8), Color(0xFF006678)],
  ),
  _FavoriteItem(
    title: 'Ordinary people',
    author: 'Diana Evans',
    coverText: 'ORDINARY\nPEOPLE',
    colors: [Color(0xFFFFD449), Color(0xFFEFAE1E)],
  ),
];