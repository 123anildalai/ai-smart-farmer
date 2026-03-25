// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appTitle => 'ખેડૂત સહાયક';

  @override
  String get takePhoto => 'ફોટો લો';

  @override
  String get chooseGallery => 'ગેલેરીમાંથી પસંદ કરો';

  @override
  String get analyzing => 'તમારા છોડનું વિશ્લેષણ થઈ રહ્યું છે...';

  @override
  String get takePlantPhoto => 'તમારા છોડનો ફોટો લો';

  @override
  String get analysisResult => 'વિશ્લેષણ પરિણામ';

  @override
  String get confidenceLabel => 'વિશ્વાસ';

  @override
  String get waterLabel => 'પાણી';

  @override
  String get sunlightLabel => 'સૂર્યપ્રકાશ';

  @override
  String get growsInLabel => 'વિકાસ સમય';

  @override
  String get daysLabel => 'દિવસ';

  @override
  String get healthy => 'છોડ સ્વસ્થ છે';

  @override
  String get severityLabel => 'તીવ્રતા';

  @override
  String get treatmentLabel => 'ઉપચાર';

  @override
  String get readAloud => 'પરિણામ બોલીને સાંભળાવો';

  @override
  String speechPlant(Object plantName) {
    return 'તમારો છોડ $plantName છે.';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'વિશ્વાસ $confidence ટકા છે.';
  }

  @override
  String get speechHealthy => 'છોડ સ્વસ્થ લાગે છે.';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'રોગ જોવા મળ્યો: $disease. $treatment';
  }
}
