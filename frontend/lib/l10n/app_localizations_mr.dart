// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'शेतकरी सहाय्यक';

  @override
  String get takePhoto => 'फोटो काढा';

  @override
  String get chooseGallery => 'गॅलरीतून निवडा';

  @override
  String get analyzing => 'तुमच्या रोपाचे विश्लेषण सुरू आहे...';

  @override
  String get takePlantPhoto => 'तुमच्या रोपाचा फोटो काढा';

  @override
  String get analysisResult => 'विश्लेषण निकाल';

  @override
  String get confidenceLabel => 'विश्वास';

  @override
  String get waterLabel => 'पाणी';

  @override
  String get sunlightLabel => 'सूर्यप्रकाश';

  @override
  String get growsInLabel => 'वाढीचा कालावधी';

  @override
  String get daysLabel => 'दिवस';

  @override
  String get healthy => 'रोप निरोगी आहे';

  @override
  String get severityLabel => 'तीव्रता';

  @override
  String get treatmentLabel => 'उपचार';

  @override
  String get readAloud => 'निकाल मोठ्याने वाचा';

  @override
  String speechPlant(Object plantName) {
    return 'तुमचे रोप $plantName आहे.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'विश्वास $confidence टक्के आहे.';
  }

  @override
  String get speechHealthy => 'रोप निरोगी दिसत आहे.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'रोग आढळला: $disease. $treatment';
  }
}
