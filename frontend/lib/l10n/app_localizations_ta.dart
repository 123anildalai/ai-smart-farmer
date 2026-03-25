// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'விவசாயி உதவியாளர்';

  @override
  String get takePhoto => 'புகைப்படம் எடுக்கவும்';

  @override
  String get chooseGallery => 'கேலரியில் இருந்து தேர்வு செய்யவும்';

  @override
  String get analyzing => 'உங்கள் செடி பகுப்பாய்வு செய்யப்படுகிறது...';

  @override
  String get takePlantPhoto => 'உங்கள் செடியின் புகைப்படம் எடுக்கவும்';

  @override
  String get analysisResult => 'பகுப்பாய்வு முடிவு';

  @override
  String get confidenceLabel => 'நம்பகத்தன்மை';

  @override
  String get waterLabel => 'தண்ணீர்';

  @override
  String get sunlightLabel => 'சூரியஒளி';

  @override
  String get growsInLabel => 'வளரும் காலம்';

  @override
  String get daysLabel => 'நாட்கள்';

  @override
  String get healthy => 'செடி ஆரோக்கியமாக உள்ளது';

  @override
  String get severityLabel => 'தீவிரம்';

  @override
  String get treatmentLabel => 'சிகிச்சை';

  @override
  String get readAloud => 'முடிவை ஒலிக்க';

  @override
  String speechPlant(Object plantName) {
    return 'உங்கள் செடி $plantName.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'நம்பகத்தன்மை $confidence சதவீதம்.';
  }

  @override
  String get speechHealthy => 'இந்த செடி ஆரோக்கியமாக உள்ளது.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'நோய் கண்டறியப்பட்டது: $disease. $treatment';
  }
}
