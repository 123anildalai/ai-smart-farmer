// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'ਕਿਸਾਨ ਸਹਾਇਕ';

  @override
  String get takePhoto => 'ਫੋਟੋ ਲਓ';

  @override
  String get chooseGallery => 'ਗੈਲਰੀ ਤੋਂ ਚੁਣੋ';

  @override
  String get analyzing => 'ਤੁਹਾਡੇ ਪੌਦੇ ਦਾ ਵਿਸ਼ਲੇਸ਼ਣ ਕੀਤਾ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String get takePlantPhoto => 'ਆਪਣੇ ਪੌਦੇ ਦੀ ਫੋਟੋ ਲਓ';

  @override
  String get analysisResult => 'ਵਿਸ਼ਲੇਸ਼ਣ ਨਤੀਜਾ';

  @override
  String get confidenceLabel => 'ਭਰੋਸਾ';

  @override
  String get waterLabel => 'ਪਾਣੀ';

  @override
  String get sunlightLabel => 'ਧੁੱਪ';

  @override
  String get growsInLabel => 'ਵਧਣ ਦਾ ਸਮਾਂ';

  @override
  String get daysLabel => 'ਦਿਨ';

  @override
  String get healthy => 'ਪੌਦਾ ਸਿਹਤਮੰਦ ਹੈ';

  @override
  String get severityLabel => 'ਤੀਬਰਤਾ';

  @override
  String get treatmentLabel => 'ਇਲਾਜ';

  @override
  String get readAloud => 'ਨਤੀਜਾ ਸੁਣਾਓ';

  @override
  String speechPlant(Object plantName) {
    return 'ਤੁਹਾਡਾ ਪੌਦਾ $plantName ਹੈ.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'ਭਰੋਸਾ $confidence ਫੀਸਦੀ ਹੈ.';
  }

  @override
  String get speechHealthy => 'ਪੌਦਾ ਸਿਹਤਮੰਦ ਲੱਗਦਾ ਹੈ.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'ਰੋਗ ਮਿਲਿਆ ਹੈ: $disease. $treatment';
  }
}
