// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Kisan Assistant';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get chooseGallery => 'Choose from Gallery';

  @override
  String get analyzing => 'Analyzing your plant...';

  @override
  String get takePlantPhoto => 'Take a photo of your plant';

  @override
  String get analysisResult => 'Analysis Result';

  @override
  String get confidenceLabel => 'Confidence';

  @override
  String get waterLabel => 'Water';

  @override
  String get sunlightLabel => 'Sunlight';

  @override
  String get growsInLabel => 'Grows in';

  @override
  String get daysLabel => 'days';

  @override
  String get healthy => 'Plant is Healthy';

  @override
  String get severityLabel => 'Severity';

  @override
  String get treatmentLabel => 'Treatment';

  @override
  String get readAloud => 'Read Results Aloud';

  @override
  String speechPlant(Object plantName) {
    return 'Your plant is $plantName.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'Confidence is $confidence percent.';
  }

  @override
  String get speechHealthy => 'The plant looks healthy.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'Disease detected: $disease. $treatment';
  }
}
