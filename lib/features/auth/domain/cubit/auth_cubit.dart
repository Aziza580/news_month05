import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:lesson01_month05_news/features/auth/domain/cubit/auth_state.dart';
import 'package:lesson01_month05_news/features/auth/domain/repo/auth_repository.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.authRepository}) : super(const AuthInitial());

  final AuthRepository authRepository;

  Future<void> auth(String login, String password) async {
    emit(const AuthLoading());

    try {
      final result = await authRepository.auth(login, password);

      if (result) {
        emit(const AuthSuccess());
      } else {
        emit(const AuthFailure('Ошибка авторизации'));
      }
    } catch (error) {
      emit(AuthFailure(error.toString()));
    }
  }

  Future<void> logout() async {
  await authRepository.logout();
  emit(const AuthInitial());
 
}
}