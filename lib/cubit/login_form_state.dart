import 'package:equatable/equatable.dart';

class LoginFormState extends Equatable {
  const LoginFormState({
    this.email = '',
    this.password = '',
    this.isPasswordVisible = false,
    this.emailError,
    this.passwordError,
  });

  final String email;
  final String password;
  final bool isPasswordVisible;
  final String? emailError;
  final String? passwordError;

  bool get isValid =>
      email.isNotEmpty &&
      password.isNotEmpty &&
      emailError == null &&
      passwordError == null;

  LoginFormState copyWith({
    String? email,
    String? password,
    bool? isPasswordVisible,
    String? emailError,
    String? passwordError,
    bool clearEmailError = false,
    bool clearPasswordError = false,
  }) {
    return LoginFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      emailError: clearEmailError ? null : (emailError ?? this.emailError),
      passwordError:
          clearPasswordError ? null : (passwordError ?? this.passwordError),
    );
  }

  @override
  List<Object?> get props => [
        email,
        password,
        isPasswordVisible,
        emailError,
        passwordError,
      ];
}
