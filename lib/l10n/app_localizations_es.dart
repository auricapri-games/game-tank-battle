// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Tank Battle';

  @override
  String get tagline => 'Duelos en el caldero arcade';

  @override
  String get play => 'JUGAR';

  @override
  String get settings => 'Ajustes';

  @override
  String get removeAds => 'Quitar anuncios';

  @override
  String get legal => 'Términos y privacidad';

  @override
  String get levelSelect => 'Niveles';

  @override
  String get bestScore => 'Récord';

  @override
  String get currentScore => 'Victorias';

  @override
  String get phaseLabel => 'Fase';

  @override
  String get tutorial => 'Arrastra para mover • toca para disparar';

  @override
  String get victory => '¡Victoria!';

  @override
  String get gameOver => 'Te alcanzaron';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get backHome => 'Volver al inicio';

  @override
  String get nextPhase => 'Siguiente fase';

  @override
  String get soundOn => 'Sonido activado';

  @override
  String get vibrationOn => 'Vibración activada';

  @override
  String get removeAdsBlurb => 'Paga una vez. Sin anuncios. Para siempre.';

  @override
  String get purchaseRestore => 'Restaurar compra';

  @override
  String get purchaseBuy => 'Comprar ahora';

  @override
  String get purchaseUnavailable =>
      'Tienda no disponible — intenta de nuevo pronto.';

  @override
  String get phasePrefix => 'Fase';

  @override
  String scoreOf(Object score, Object target) {
    return '$score / $target';
  }

  @override
  String get ammoReady => 'MUNICIÓN LISTA';

  @override
  String get reloading => 'RECARGANDO';

  @override
  String get pause => 'Pausa';

  @override
  String get resume => 'Continuar';

  @override
  String get quit => 'Salir';

  @override
  String get consentNeeded =>
      'Acepta la política de privacidad para continuar.';
}
