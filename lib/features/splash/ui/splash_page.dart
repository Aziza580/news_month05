import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:lesson01_month05_news/core/di/service_locator.dart';
import 'package:lesson01_month05_news/core/router/app_router.gr.dart';
import 'package:lesson01_month05_news/core/services/secure_storage_service/secure_storage_service.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    try {
      final secureStorageService = getIt<SecureStorageService>();
      final token = await secureStorageService.read(
        SecureStorageKeys.accessToken,
      );

      if (!mounted) return;

      if (token != null && token.isNotEmpty) {
        context.router.replaceAll([const MainRoute()]);
      } else {
        context.router.replaceAll([const AuthRoute()]);
      }
    } catch (e, stackTrace) {
      debugPrint('Splash auth check failed: $e');
      debugPrint('$stackTrace');
      if (!mounted) return;
      context.router.replaceAll([const AuthRoute()]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: CircularProgressIndicator(color: Colors.black)),
    );
  }
}
