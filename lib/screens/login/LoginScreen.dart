import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netmirror/bloc/auth/auth_bloc.dart';
import 'package:netmirror/bloc/auth/auth_event.dart';
import 'package:netmirror/bloc/auth/auth_state.dart';
import 'package:netmirror/constants/constants.dart';
import 'package:netmirror/cubit/login_form_cubit.dart';
import 'package:netmirror/cubit/login_form_state.dart';
import 'package:netmirror/screens/signup/SignupScreen.dart';
import 'package:netmirror/widgets/auth/auth_submit_button.dart';
import 'package:netmirror/widgets/auth/auth_text_field.dart';
import 'package:netmirror/widgets/auth/google_sign_in_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginFormCubit(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthActionFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.message)));
          context.read<AuthBloc>().add(const AuthActionFailureAcknowledged());
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: AppSpacing.screenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.xxxl),
                Text('Sign In', style: AppFonts.heroTitle),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Welcome back to NetMirror',
                  style: AppFonts.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xxl),
                BlocBuilder<LoginFormCubit, LoginFormState>(
                  builder: (context, formState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthTextField(
                          label: 'Email',
                          hint: 'Enter your email',
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          onChanged: context.read<LoginFormCubit>().emailChanged,
                          errorText: formState.emailError,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AuthTextField(
                          label: 'Password',
                          hint: 'Enter your password',
                          obscureText: !formState.isPasswordVisible,
                          textInputAction: TextInputAction.done,
                          onChanged:
                              context.read<LoginFormCubit>().passwordChanged,
                          errorText: formState.passwordError,
                          suffixIcon: IconButton(
                            icon: Icon(
                              formState.isPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.iconMuted,
                            ),
                            onPressed: context
                                .read<LoginFormCubit>()
                                .togglePasswordVisibility,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, authState) {
                    final isLoading = authState is AuthLoading;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthSubmitButton(
                          label: 'Sign In',
                          isLoading: isLoading,
                          onPressed: () => _onSignInPressed(context),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        GoogleSignInButton(
                          isLoading: isLoading,
                          onPressed: () => context.read<AuthBloc>().add(
                                const AuthGoogleSignInRequested(),
                              ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('New to NetMirror? ', style: AppFonts.bodyMedium),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SignupScreen(),
                          ),
                        );
                      },
                      child: const Text('Sign up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onSignInPressed(BuildContext context) {
    final formCubit = context.read<LoginFormCubit>();
    if (!formCubit.validate()) return;

    final formState = formCubit.state;
    context.read<AuthBloc>().add(
          AuthEmailSignInRequested(
            email: formState.email.trim(),
            password: formState.password,
          ),
        );
  }
}
