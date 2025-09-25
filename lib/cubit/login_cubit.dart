import 'package:bloc/bloc.dart';

class LoginState {
  final bool isLoggedIn;
  final String username;

  LoginState({required this.isLoggedIn, this.username = ""});
}

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginState(isLoggedIn: false));

  void login(String username, String password) {
    // Contoh validasi sederhana
    if (username.isNotEmpty && password.isNotEmpty) {
      emit(LoginState(isLoggedIn: true, username: username));
    } else {
      emit(LoginState(isLoggedIn: false));
    }
  }

  void logout() {
    emit(LoginState(isLoggedIn: false));
  }
}
