import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'service_locator.config.dart';
import 'package:talker_flutter/talker_flutter.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> setupServiceLocator() async => getIt.init();

@module
abstract class AppModule {

  @singleton
  Talker get talker => TalkerFlutter.init();

  @singleton
  Dio dio(Talker talker) {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://newsapi.org/",
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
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
          hiddenHeaders: {'X-Api-Key'},
        ),
      ),
    );
     return dio;
  }

    @lazySingleton
    FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

    // dio.interceptors.add(
    //   TalkerDioLogger(
    //     talker: talker,
    //     settings: const TalkerDioLoggerSettings(
    //       printRequestData: true,
    //       printRequestHeaders: false,
    //       printResponseData: true,
    //       printResponseMessage: true,
    //       printResponseHeaders: true,
    //       printResponseTime: true,
    //       hiddenHeaders: {'X-Api-Key'},
    //     ),
    //   ),
    // );
}