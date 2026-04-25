import 'package:auricapri_games_common/auricapri_games_common.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ds/app_colors.dart';
import '../widgets/gradient_background.dart';
import 'tank_legal_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final ValueNotifier<bool> _sound = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _vibration = ValueNotifier<bool>(true);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final p = await SharedPreferences.getInstance();
      if (!mounted) return;
      _sound.value = p.getBool('sound') ?? true;
      _vibration.value = p.getBool('vibration') ?? true;
    });
  }

  Future<void> _persist(String key, bool value) async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(key, value);
  }

  @override
  void dispose() {
    _sound.dispose();
    _vibration.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              _appBar(context, l10n.settings),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  children: [
                    ValueListenableBuilder<bool>(
                      valueListenable: _sound,
                      builder: (_, v, __) => SettingsToggle(
                        label: l10n.soundOn,
                        value: v,
                        onChanged: (nv) {
                          _sound.value = nv;
                          _persist('sound', nv);
                        },
                      ),
                    ),
                    ValueListenableBuilder<bool>(
                      valueListenable: _vibration,
                      builder: (_, v, __) => SettingsToggle(
                        label: l10n.vibrationOn,
                        value: v,
                        onChanged: (nv) {
                          _vibration.value = nv;
                          _persist('vibration', nv);
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    const LocalStorageNotice(),
                    LegalLink(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const TankLegalScreen(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appBar(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
      child: Row(
        children: [
          const AdaptiveBackButton(),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
