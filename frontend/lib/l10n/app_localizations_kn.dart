// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'ರೈತ ಸಹಾಯಕ';

  @override
  String get takePhoto => 'ಫೋಟೋ ತೆಗೆಯಿರಿ';

  @override
  String get chooseGallery => 'ಗ್ಯಾಲರಿಯಿಂದ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get analyzing => 'ನಿಮ್ಮ ಸಸಿಯನ್ನು ವಿಶ್ಲೇಷಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get takePlantPhoto => 'ನಿಮ್ಮ ಸಸ್ಯದ ಫೋಟೋ ತೆಗೆಯಿರಿ';

  @override
  String get analysisResult => 'ವಿಶ್ಲೇಷಣೆಯ ಫಲಿತಾಂಶ';

  @override
  String get confidenceLabel => 'ನಂಬಿಕೆ';

  @override
  String get waterLabel => 'ನೀರು';

  @override
  String get sunlightLabel => 'ಸೂರ್ಯಬೆಳಕು';

  @override
  String get growsInLabel => 'ಬೆಳೆಯುವ ಅವಧಿ';

  @override
  String get daysLabel => 'ದಿನಗಳು';

  @override
  String get healthy => 'ಸಸಿ ಆರೋಗ್ಯಕರವಾಗಿದೆ';

  @override
  String get severityLabel => 'ತೀವ್ರತೆ';

  @override
  String get treatmentLabel => 'ಚಿಕಿತ್ಸೆ';

  @override
  String get readAloud => 'ಫಲಿತಾಂಶವನ್ನು ಓದಿ ಕೇಳಿಸಿ';

  @override
  String speechPlant(Object plantName) {
    return 'ನಿಮ್ಮ ಸಸಿ $plantName.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'ನಂಬಿಕೆ $confidence ಶೇಕಡಾ.';
  }

  @override
  String get speechHealthy => 'ಸಸಿ ಆರೋಗ್ಯಕರವಾಗಿ ಕಾಣುತ್ತಿದೆ.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'ರೋಗ ಪತ್ತೆಯಾಗಿದೆ: $disease. $treatment';
  }
}
