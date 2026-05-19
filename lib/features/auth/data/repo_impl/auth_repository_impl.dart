import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/features/auth/data/data_source/api/auth_remote_data_source.dart';
import 'package:lesson01_month05_news/features/auth/domain/repo/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({required this.authRemoteDataSource});

  final AuthRemoteDataSource authRemoteDataSource;

  @override
  Future<bool> auth(String login, String password) async {
    return await authRemoteDataSource.auth(login, password);
  }
  @override
  Future<void> logout() async {
    await authRemoteDataSource.logout();
  }
}