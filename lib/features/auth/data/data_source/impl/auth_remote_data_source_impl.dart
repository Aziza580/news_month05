import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/core/services/secure_storage_service/secure_storage_service.dart';
import 'package:lesson01_month05_news/features/auth/data/data_source/api/auth_remote_data_source.dart';
import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';

abstract final class _ApiPath {
  static const String auth = "api/auth";
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this.talker, this.secureStorageService);

  final Talker talker;
  final SecureStorageService secureStorageService;

  @override
  Future<bool> auth(String login, String password) async {
    final dio = Dio(
      BaseOptions(baseUrl: "https://geeks-flutter.free.beeceptor.com/"),
    );

    dio.interceptors.add(
      TalkerDioLogger(
        talker: talker,
        settings: const TalkerDioLoggerSettings(
          printRequestData: true,
          printRequestHeaders: false,
          printResponseData: true,
          printResponseMessage: true,
          printResponseHeaders: true,
          printResponseTime: true,
        ),
      ),
    );

    final response = await dio.post(
      _ApiPath.auth,
      data: {"login": login, "password": password},
    );

    if (response.statusCode == 200 && response.data != null) {
      final accessToken = response.data["access_token"];
      final refreshToken = response.data["refresh_token"];

      await secureStorageService.write(
        accessToken,
        SecureStorageKeys.accessToken,
      );
      await secureStorageService.write(
        refreshToken,
        SecureStorageKeys.refreshToken,
      );

      return true;
    }
    return false;
  }

  @override
Future<void> logout() async {
  await secureStorageService.delete(SecureStorageKeys.accessToken);
  await secureStorageService.delete(SecureStorageKeys.refreshToken);
}
}