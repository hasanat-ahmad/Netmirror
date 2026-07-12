import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netmirror/bloc/auth/auth_bloc.dart';
import 'package:netmirror/bloc/auth/auth_event.dart';
import 'package:netmirror/bloc/auth/auth_state.dart';
import 'package:netmirror/constants/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final email = state is AuthAuthenticated
            ? (state.user.email ?? 'User')
            : 'User';

        return Scaffold(
          appBar: AppBar(
            title: const Text('NetMirror'),
            actions: [
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  final isLoading = authState is AuthLoading;
                  return TextButton(
                    onPressed: isLoading
                        ? null
                        : () => context
                            .read<AuthBloc>()
                            .add(const AuthSignOutRequested()),
                    child: isLoading
                        ? const SizedBox(
                            width: AppSpacing.iconMd,
                            height: AppSpacing.iconMd,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Sign Out'),
                  );
                },
              ),
            ],
          ),
          body: Center(
            child: Padding(
              padding: AppSpacing.screenPadding,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.netflixRed,
                      borderRadius: AppSpacing.borderRadiusSm,
                    ),
                    width: AppSpacing.logoSizeLarge,
                    height: AppSpacing.logoSizeLarge,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Image(
                      image: const NetworkImage(
                        'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/Netflix_2016_N_logo.svg/500px-Netflix_2016_N_logo.svg.png',
                      ),
                      color: AppColors.textPrimary,
                      colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text('Welcome to NetMirror', style: AppFonts.titleLarge),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Signed in as $email',
                    style: AppFonts.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Browse UI coming soon.',
                    style: AppFonts.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
