import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lesson01_month05_news/core/di/service_locator.dart';
import 'package:lesson01_month05_news/core/router/app_router.gr.dart';
import 'package:lesson01_month05_news/core/services/secure_storage_service/secure_storage_service.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 80, 26, 130),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Preferences',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF242424),
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 26),
              const _MenuDivider(),
              for (final item in _menuItems) _MenuItem(title: item),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: title == 'LOGOUT'
          ? () async {
            final router = context.router;
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: const Text('Подтвердите выход из системы'),
                  content: const Text('Вы уверены что хотите выйти?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: const Text('Нет'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: const Text('Да'),
                    ),
                  ],
                );
              },
            );

            if (confirmed != true) return;

            if (!context.mounted) return;
            
            //удаление токенов
            await getIt<SecureStorageService>().delete(
              SecureStorageKeys.accessToken,
            );
            await getIt<SecureStorageService>().delete(
              SecureStorageKeys.refreshToken,
            );
            //это очищает данные авторизации
            router.replaceAll([const AuthRoute()]);
          }
          : title == 'ACCOUNT'
              ? () {
                  context.router.push(const AccountRoute());
                }
          : null,

      child: Column(
        children: [
          SizedBox(
            height: 40,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF242424),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                if (title != 'LOGOUT')
                  const Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: Colors.black,
                  ),
              ],
            ),
          ),
          const _MenuDivider(),
        ],
      ),
    );
  }
}

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, thickness: 1, color: Color(0xFFE7E7E7));
  }
}

const _menuItems = ['ACCOUNT', 'SETTINGS', 'GENRES PREFERENCES', 'LOGOUT'];
