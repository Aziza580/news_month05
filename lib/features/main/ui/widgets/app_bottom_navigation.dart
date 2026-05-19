import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({super.key, required this.navBarConfig});

  final NavBarConfig navBarConfig;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            height: 84,
            padding: const EdgeInsets.fromLTRB(26, 13, 26, 22),
            decoration: const BoxDecoration(
              color: Color(0xF7FFFFFF),
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 24,
                  offset: Offset(0, -8),
                ),
              ],
            ),
            child: Row(
              children: [
                for (final entry in navBarConfig.items.indexed)
                  Expanded(
                    flex: navBarConfig.selectedIndex == entry.$1 ? 2 : 1,
                    child: _BottomNavigationItem(
                      item: entry.$2,
                      isSelected: navBarConfig.selectedIndex == entry.$1,
                      onTap: () => navBarConfig.onItemSelected(entry.$1),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNavigationItem extends StatelessWidget {
  const _BottomNavigationItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final ItemConfig item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final title = item.title ?? '';

    return Semantics(
      button: true,
      selected: isSelected,
      label: title,
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final showTitle = isSelected && constraints.maxWidth >= 92;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              height: 42,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              padding: EdgeInsets.symmetric(horizontal: showTitle ? 12 : 10),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
                boxShadow: isSelected
                    ? const [
                        BoxShadow(
                          color: Color(0x0F000000),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: showTitle
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconTheme(
                          data: const IconThemeData(
                            color: Colors.black,
                            size: 25,
                          ),
                          child: item.icon,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Center(
                      child: IconTheme(
                        data: const IconThemeData(
                          color: Colors.black,
                          size: 25,
                        ),
                        child: item.icon,
                      ),
                    ),
            );
          },
        ),
      ),
    );
  }
}