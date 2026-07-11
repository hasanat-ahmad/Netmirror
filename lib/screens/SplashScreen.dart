import 'package:flutter/material.dart';
import 'package:netmirror/constants/constants.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.netflixRed,
                borderRadius: AppSpacing.borderRadiusSm,
              ),
              width: AppSpacing.logoSizeExtraLarge,
              height: AppSpacing.logoSizeExtraLarge,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Image(
                image: const NetworkImage(
                  'https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/Netflix_2016_N_logo.svg/500px-Netflix_2016_N_logo.svg.png',
                ),
                color: AppColors.textPrimary,
                colorBlendMode: BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
