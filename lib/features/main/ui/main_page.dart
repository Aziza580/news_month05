import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:lesson01_month05_news/features/favorites/ui/favorites_page.dart';
import 'package:lesson01_month05_news/features/main/ui/widgets/app_bottom_navigation.dart';
import 'package:lesson01_month05_news/features/menu/ui/menu_page.dart';
import 'package:lesson01_month05_news/features/news/ui/news_page.dart';
import 'package:lesson01_month05_news/features/news/ui/everything_page.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';


@RoutePage()
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      backgroundColor: Colors.white,
      navBarOverlap: const NavBarOverlap.full(),
      screenTransitionAnimation: const ScreenTransitionAnimation(
        duration: Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      ),
      tabs: [
        PersistentTabConfig(
          screen: const NewsPage(),
          item: ItemConfig(
            icon: const Icon(Icons.manage_search_outlined),
            title: 'EXPLORE',
            activeForegroundColor: Colors.black,
            inactiveForegroundColor: Colors.black,
          ),
        ),
        PersistentTabConfig(
          screen: const FavoritesPage(),
          item: ItemConfig(
            icon: const Icon(Icons.favorite_border_rounded),
            title: 'FAVOURITE',
            activeForegroundColor: Colors.black,
            inactiveForegroundColor: Colors.black,
          ),
        ),
        PersistentTabConfig(
          screen: const MenuPage(),
          item: ItemConfig(
            icon: const Icon(Icons.menu_rounded),
            title: 'MENU',
            activeForegroundColor: Colors.black,
            inactiveForegroundColor: Colors.black,
          ),
        ),
        PersistentTabConfig(
          screen: const EverythingPage(),
          item: ItemConfig(
            icon: const Icon(Icons.apps),
            title: 'EVERYTHING',
            activeForegroundColor: Colors.black,
            inactiveForegroundColor: Colors.black,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) {
        return AppBottomNavigation(navBarConfig: navBarConfig);
      },
    );
  }
}