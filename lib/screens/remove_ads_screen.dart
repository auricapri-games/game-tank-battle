import 'package:auricapri_games_common/auricapri_games_common.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

import '../ds/app_colors.dart';
import '../widgets/gradient_background.dart';

class RemoveAdsScreen extends StatelessWidget {
  const RemoveAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
                child: Row(
                  children: [
                    const AdaptiveBackButton(),
                    const SizedBox(width: 8),
                    Text(
                      l10n.removeAds,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 12,),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/sprites/mascot.png',
                        width: 140,
                        height: 140,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.removeAdsBlurb,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.6,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: l10n.purchaseBuy,
                        icon: Icons.shopping_bag_rounded,
                        onPressed: () => _showUnavailable(context, l10n),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => _showUnavailable(context, l10n),
                        child: Text(
                          l10n.purchaseRestore,
                          style: const TextStyle(color: AppColors.accent),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showUnavailable(BuildContext context, AppLocalizations l10n) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.backgroundAlt,
        content: Text(
          l10n.purchaseUnavailable,
          style: const TextStyle(color: AppColors.text),
        ),
      ),
    );
  }
}
