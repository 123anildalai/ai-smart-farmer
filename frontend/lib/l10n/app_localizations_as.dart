// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Assamese (`as`).
class AppLocalizationsAs extends AppLocalizations {
  AppLocalizationsAs([String locale = 'as']) : super(locale);

  @override
  String get appTitle => 'কৃষক সহায়ক';

  @override
  String get takePhoto => 'ফটো লওক';

  @override
  String get chooseGallery => 'গেলাৰীৰ পৰা বাছনি কৰক';

  @override
  String get analyzing => 'আপোনাৰ গছ বিশ্লেষণ কৰা হৈছে...';

  @override
  String get takePlantPhoto => 'আপোনাৰ গছৰ ফটো লওক';

  @override
  String get analysisResult => 'বিশ্লেষণ ফলাফল';

  @override
  String get confidenceLabel => 'বিশ্বাস';

  @override
  String get waterLabel => 'পানী';

  @override
  String get sunlightLabel => 'সূৰ্যৰ পোহৰ';

  @override
  String get growsInLabel => 'বাঢ়িবলৈ সময়';

  @override
  String get daysLabel => 'দিন';

  @override
  String get healthy => 'গছ সুস্থ আছে';

  @override
  String get severityLabel => 'তীব্ৰতা';

  @override
  String get treatmentLabel => 'চিকিৎসা';

  @override
  String get readAloud => 'ফলাফল পঢ়ি শুনাওক';

  @override
  String speechPlant(Object plantName) {
    return 'আপোনাৰ গছ $plantName।';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'বিশ্বাস $confidence শতাংশ।';
  }

  @override
  String get speechHealthy => 'গছটো সুস্থ দেখা গৈছে।';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'ৰোগ ধৰা পৰিছে: $disease। $treatment';
  }
}
