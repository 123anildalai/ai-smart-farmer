// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get appTitle => 'किसान सहायक';

  @override
  String get takePhoto => 'फोटो खिच्नुहोस्';

  @override
  String get chooseGallery => 'ग्यालेरीबाट छान्नुहोस्';

  @override
  String get analyzing => 'तपाईंको बिरुवाको विश्लेषण भइरहेको छ...';

  @override
  String get takePlantPhoto => 'तपाईंको बिरुवाको फोटो खिच्नुहोस्';

  @override
  String get analysisResult => 'विश्लेषण नतिजा';

  @override
  String get confidenceLabel => 'विश्वास';

  @override
  String get waterLabel => 'पानी';

  @override
  String get sunlightLabel => 'घाम';

  @override
  String get growsInLabel => 'बढ्ने समय';

  @override
  String get daysLabel => 'दिन';

  @override
  String get healthy => 'बिरुवा स्वस्थ छ';

  @override
  String get severityLabel => 'गम्भीरता';

  @override
  String get treatmentLabel => 'उपचार';

  @override
  String get readAloud => 'नतिजा पढेर सुनाउनुहोस्';

  @override
  String speechPlant(Object plantName) {
    return 'तपाईंको बिरुवा $plantName हो।';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'विश्वास $confidence प्रतिशत छ।';
  }

  @override
  String get speechHealthy => 'बिरुवा स्वस्थ देखिन्छ।';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'रोग देखियो: $disease। $treatment';
  }
}
