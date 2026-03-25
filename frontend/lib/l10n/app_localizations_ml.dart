// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'കർഷക സഹായി';

  @override
  String get takePhoto => 'ഫോട്ടോ എടുക്കുക';

  @override
  String get chooseGallery => 'ഗാലറിയിൽ നിന്ന് തിരഞ്ഞെടുക്കുക';

  @override
  String get analyzing => 'നിങ്ങളുടെ ചെടി വിശകലനം ചെയ്യുകയാണ്...';

  @override
  String get takePlantPhoto => 'നിങ്ങളുടെ ചെടിയുടെ ഫോട്ടോ എടുക്കുക';

  @override
  String get analysisResult => 'വിശകലന ഫലം';

  @override
  String get confidenceLabel => 'വിശ്വാസം';

  @override
  String get waterLabel => 'വെള്ളം';

  @override
  String get sunlightLabel => 'സൂര്യപ്രകാശം';

  @override
  String get growsInLabel => 'വളരാൻ വേണ്ട സമയം';

  @override
  String get daysLabel => 'ദിവസങ്ങൾ';

  @override
  String get healthy => 'ചെടി ആരോഗ്യകരമാണ്';

  @override
  String get severityLabel => 'തീവ്രത';

  @override
  String get treatmentLabel => 'ചികിത്സ';

  @override
  String get readAloud => 'ഫലം വായിച്ചു കേൾപ്പിക്കുക';

  @override
  String speechPlant(Object plantName) {
    return 'നിങ്ങളുടെ ചെടി $plantName ആണ്.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'വിശ്വാസം $confidence ശതമാനം.';
  }

  @override
  String get speechHealthy => 'ചെടി ആരോഗ്യകരമായി കാണപ്പെടുന്നു.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'രോഗം കണ്ടെത്തി: $disease. $treatment';
  }
}
