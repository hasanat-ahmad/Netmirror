import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netmirror/bloc/auth/auth_bloc.dart';
import 'package:netmirror/bloc/auth/auth_event.dart';
import 'package:netmirror/bloc/auth/auth_state.dart';
import 'package:netmirror/constants/constants.dart';
import 'package:netmirror/cubit/signup_form_cubit.dart';
import 'package:netmirror/cubit/signup_form_state.dart';
import 'package:netmirror/widgets/auth/auth_submit_button.dart';
import 'package:netmirror/widgets/auth/auth_text_field.dart';
import 'package:netmirror/widgets/auth/google_sign_in_button.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignupFormCubit(),
      child: const _SignupView(),
    );
  }
}

class _SignupView extends StatelessWidget {
  const _SignupView();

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
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: AppSpacing.screenPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Sign Up', style: AppFonts.heroTitle),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Create your NetMirror account',
                  style: AppFonts.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xxl),
                BlocBuilder<SignupFormCubit, SignupFormState>(
                  builder: (context, formState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AuthTextField(
                          label: 'Email',
                          hint: 'Enter your email',
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          onChanged: context.read<SignupFormCubit>().emailChanged,
                          errorText: formState.emailError,
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AuthTextField(
                          label: 'Password',
                          hint: 'Create a password',
                          obscureText: !formState.isPasswordVisible,
                          textInputAction: TextInputAction.next,
                          onChanged:
                              context.read<SignupFormCubit>().passwordChanged,
                          errorText: formState.passwordError,
                          suffixIcon: IconButton(
                            icon: Icon(
                              formState.isPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.iconMuted,
                            ),
                            onPressed: context
                                .read<SignupFormCubit>()
                                .togglePasswordVisibility,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AuthTextField(
                          label: 'Confirm Password',
                          hint: 'Re-enter your password',
                          obscureText: !formState.isConfirmPasswordVisible,
                          textInputAction: TextInputAction.done,
                          onChanged: context
                              .read<SignupFormCubit>()
                              .confirmPasswordChanged,
                          errorText: formState.confirmPasswordError,
                          suffixIcon: IconButton(
                            icon: Icon(
                              formState.isConfirmPasswordVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.iconMuted,
                            ),
                            onPressed: context
                                .read<SignupFormCubit>()
                                .toggleConfirmPasswordVisibility,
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
                          label: 'Sign Up',
                          isLoading: isLoading,
                          onPressed: () => _onSignUpPressed(context),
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
                    Text('Already have an account? ', style: AppFonts.bodyMedium),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Sign in'),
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

  void _onSignUpPressed(BuildContext context) {
    final formCubit = context.read<SignupFormCubit>();
    if (!formCubit.validate()) return;

    final formState = formCubit.state;
    context.read<AuthBloc>().add(
          AuthEmailSignUpRequested(
            email: formState.email.trim(),
            password: formState.password,
          ),
        );
  }
}
