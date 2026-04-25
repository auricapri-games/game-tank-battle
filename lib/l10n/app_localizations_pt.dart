// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Tank Battle';

  @override
  String get tagline => 'Duelos no caldeirão arcade';

  @override
  String get play => 'JOGAR';

  @override
  String get settings => 'Configurações';

  @override
  String get removeAds => 'Remover Anúncios';

  @override
  String get legal => 'Termos & Privacidade';

  @override
  String get levelSelect => 'Fases';

  @override
  String get bestScore => 'Recorde';

  @override
  String get currentScore => 'Vitórias';

  @override
  String get phaseLabel => 'Fase';

  @override
  String get tutorial => 'Arraste para mover • toque para atirar';

  @override
  String get victory => 'Vitória!';

  @override
  String get gameOver => 'Você foi atingido';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get backHome => 'Voltar ao começo';

  @override
  String get nextPhase => 'Próxima fase';

  @override
  String get soundOn => 'Som ligado';

  @override
  String get vibrationOn => 'Vibração ligada';

  @override
  String get removeAdsBlurb => 'Pague uma vez. Sem anúncios. Para sempre.';

  @override
  String get purchaseRestore => 'Restaurar compra';

  @override
  String get purchaseBuy => 'Comprar agora';

  @override
  String get purchaseUnavailable =>
      'Loja indisponível agora — tente em alguns instantes.';

  @override
  String get phasePrefix => 'Fase';

  @override
  String scoreOf(Object score, Object target) {
    return '$score / $target';
  }

  @override
  String get ammoReady => 'MUNIÇÃO PRONTA';

  @override
  String get reloading => 'RECARREGANDO';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Continuar';

  @override
  String get quit => 'Sair';

  @override
  String get consentNeeded => 'Aceite a política de privacidade para jogar.';
}
