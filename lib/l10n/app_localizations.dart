import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt')
  ];

  /// No description provided for @appTitle.
  ///
  /// In pt, this message translates to:
  /// **'Tank Battle'**
  String get appTitle;

  /// No description provided for @tagline.
  ///
  /// In pt, this message translates to:
  /// **'Duelos no caldeirão arcade'**
  String get tagline;

  /// No description provided for @play.
  ///
  /// In pt, this message translates to:
  /// **'JOGAR'**
  String get play;

  /// No description provided for @settings.
  ///
  /// In pt, this message translates to:
  /// **'Configurações'**
  String get settings;

  /// No description provided for @removeAds.
  ///
  /// In pt, this message translates to:
  /// **'Remover Anúncios'**
  String get removeAds;

  /// No description provided for @legal.
  ///
  /// In pt, this message translates to:
  /// **'Termos & Privacidade'**
  String get legal;

  /// No description provided for @levelSelect.
  ///
  /// In pt, this message translates to:
  /// **'Fases'**
  String get levelSelect;

  /// No description provided for @bestScore.
  ///
  /// In pt, this message translates to:
  /// **'Recorde'**
  String get bestScore;

  /// No description provided for @currentScore.
  ///
  /// In pt, this message translates to:
  /// **'Vitórias'**
  String get currentScore;

  /// No description provided for @phaseLabel.
  ///
  /// In pt, this message translates to:
  /// **'Fase'**
  String get phaseLabel;

  /// No description provided for @tutorial.
  ///
  /// In pt, this message translates to:
  /// **'Arraste para mover • toque para atirar'**
  String get tutorial;

  /// No description provided for @victory.
  ///
  /// In pt, this message translates to:
  /// **'Vitória!'**
  String get victory;

  /// No description provided for @gameOver.
  ///
  /// In pt, this message translates to:
  /// **'Você foi atingido'**
  String get gameOver;

  /// No description provided for @tryAgain.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get tryAgain;

  /// No description provided for @backHome.
  ///
  /// In pt, this message translates to:
  /// **'Voltar ao começo'**
  String get backHome;

  /// No description provided for @nextPhase.
  ///
  /// In pt, this message translates to:
  /// **'Próxima fase'**
  String get nextPhase;

  /// No description provided for @soundOn.
  ///
  /// In pt, this message translates to:
  /// **'Som ligado'**
  String get soundOn;

  /// No description provided for @vibrationOn.
  ///
  /// In pt, this message translates to:
  /// **'Vibração ligada'**
  String get vibrationOn;

  /// No description provided for @removeAdsBlurb.
  ///
  /// In pt, this message translates to:
  /// **'Pague uma vez. Sem anúncios. Para sempre.'**
  String get removeAdsBlurb;

  /// No description provided for @purchaseRestore.
  ///
  /// In pt, this message translates to:
  /// **'Restaurar compra'**
  String get purchaseRestore;

  /// No description provided for @purchaseBuy.
  ///
  /// In pt, this message translates to:
  /// **'Comprar agora'**
  String get purchaseBuy;

  /// No description provided for @purchaseUnavailable.
  ///
  /// In pt, this message translates to:
  /// **'Loja indisponível agora — tente em alguns instantes.'**
  String get purchaseUnavailable;

  /// No description provided for @phasePrefix.
  ///
  /// In pt, this message translates to:
  /// **'Fase'**
  String get phasePrefix;

  /// No description provided for @scoreOf.
  ///
  /// In pt, this message translates to:
  /// **'{score} / {target}'**
  String scoreOf(Object score, Object target);

  /// No description provided for @ammoReady.
  ///
  /// In pt, this message translates to:
  /// **'MUNIÇÃO PRONTA'**
  String get ammoReady;

  /// No description provided for @reloading.
  ///
  /// In pt, this message translates to:
  /// **'RECARREGANDO'**
  String get reloading;

  /// No description provided for @pause.
  ///
  /// In pt, this message translates to:
  /// **'Pausar'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get resume;

  /// No description provided for @quit.
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get quit;

  /// No description provided for @consentNeeded.
  ///
  /// In pt, this message translates to:
  /// **'Aceite a política de privacidade para jogar.'**
  String get consentNeeded;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
