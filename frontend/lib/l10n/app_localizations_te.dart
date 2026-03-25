// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'రైతు సహాయకుడు';

  @override
  String get takePhoto => 'ఫోటో తీయండి';

  @override
  String get chooseGallery => 'గ్యాలరీ నుండి ఎంచుకోండి';

  @override
  String get analyzing => 'మీ మొక్కను విశ్లేషిస్తున్నాము...';

  @override
  String get takePlantPhoto => 'మీ మొక్క ఫోటో తీయండి';

  @override
  String get analysisResult => 'విశ్లేషణ ఫలితం';

  @override
  String get confidenceLabel => 'నమ్మకం';

  @override
  String get waterLabel => 'నీరు';

  @override
  String get sunlightLabel => 'సూర్యకాంతి';

  @override
  String get growsInLabel => 'పెరుగుదల కాలం';

  @override
  String get daysLabel => 'రోజులు';

  @override
  String get healthy => 'మొక్క ఆరోగ్యంగా ఉంది';

  @override
  String get severityLabel => 'తీవ్రత';

  @override
  String get treatmentLabel => 'చికిత్స';

  @override
  String get readAloud => 'ఫలితాన్ని వినిపించండి';

  @override
  String speechPlant(Object plantName) {
    return 'మీ మొక్క $plantName.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'నమ్మకం $confidence శాతం.';
  }

  @override
  String get speechHealthy => 'మొక్క ఆరోగ్యంగా కనిపిస్తోంది.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'రోగం గుర్తించబడింది: $disease. $treatment';
  }
}
