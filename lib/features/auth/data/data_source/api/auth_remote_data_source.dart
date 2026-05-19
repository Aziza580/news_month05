abstract class AuthRemoteDataSource {
  Future<bool> auth(String login, String password);
  Future<void> logout();
}