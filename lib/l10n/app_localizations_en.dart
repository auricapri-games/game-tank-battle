// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Tank Battle';

  @override
  String get tagline => 'Duels in the arcade cauldron';

  @override
  String get play => 'PLAY';

  @override
  String get settings => 'Settings';

  @override
  String get removeAds => 'Remove Ads';

  @override
  String get legal => 'Terms & Privacy';

  @override
  String get levelSelect => 'Levels';

  @override
  String get bestScore => 'Best';

  @override
  String get currentScore => 'Wins';

  @override
  String get phaseLabel => 'Phase';

  @override
  String get tutorial => 'Drag to move • tap to shoot';

  @override
  String get victory => 'Victory!';

  @override
  String get gameOver => 'You were hit';

  @override
  String get tryAgain => 'Try again';

  @override
  String get backHome => 'Back home';

  @override
  String get nextPhase => 'Next phase';

  @override
  String get soundOn => 'Sound on';

  @override
  String get vibrationOn => 'Vibration on';

  @override
  String get removeAdsBlurb => 'Pay once. No ads. Forever.';

  @override
  String get purchaseRestore => 'Restore purchase';

  @override
  String get purchaseBuy => 'Buy now';

  @override
  String get purchaseUnavailable => 'Store unavailable — try again shortly.';

  @override
  String get phasePrefix => 'Phase';

  @override
  String scoreOf(Object score, Object target) {
    return '$score / $target';
  }

  @override
  String get ammoReady => 'AMMO READY';

  @override
  String get reloading => 'RELOADING';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get quit => 'Quit';

  @override
  String get consentNeeded => 'Accept the privacy policy to continue.';
}
