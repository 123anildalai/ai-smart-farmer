// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'किसान सहायक';

  @override
  String get takePhoto => 'फोटो लें';

  @override
  String get chooseGallery => 'गैलरी से चुनें';

  @override
  String get analyzing => 'आपके पौधे का विश्लेषण हो रहा है...';

  @override
  String get takePlantPhoto => 'अपने पौधे की फोटो लें';

  @override
  String get analysisResult => 'विश्लेषण परिणाम';

  @override
  String get confidenceLabel => 'विश्वास';

  @override
  String get waterLabel => 'पानी';

  @override
  String get sunlightLabel => 'धूप';

  @override
  String get growsInLabel => 'उगने का समय';

  @override
  String get daysLabel => 'दिन';

  @override
  String get healthy => 'पौधा स्वस्थ है';

  @override
  String get severityLabel => 'गंभीरता';

  @override
  String get treatmentLabel => 'उपचार';

  @override
  String get readAloud => 'परिणाम सुनें';

  @override
  String speechPlant(Object plantName) {
    return 'आपका पौधा $plantName है।';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'विश्वास $confidence प्रतिशत है।';
  }

  @override
  String get speechHealthy => 'पौधा स्वस्थ दिख रहा है।';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'रोग पाया गया: $disease। $treatment';
  }
}
