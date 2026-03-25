// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'কৃষক সহায়ক';

  @override
  String get takePhoto => 'ছবি তুলুন';

  @override
  String get chooseGallery => 'গ্যালারি থেকে বেছে নিন';

  @override
  String get analyzing => 'আপনার গাছ বিশ্লেষণ করা হচ্ছে...';

  @override
  String get takePlantPhoto => 'আপনার গাছের একটি ছবি তুলুন';

  @override
  String get analysisResult => 'বিশ্লেষণের ফলাফল';

  @override
  String get confidenceLabel => 'বিশ্বাসযোগ্যতা';

  @override
  String get waterLabel => 'পানি';

  @override
  String get sunlightLabel => 'রোদ';

  @override
  String get growsInLabel => 'বাড়তে সময়';

  @override
  String get daysLabel => 'দিন';

  @override
  String get healthy => 'গাছটি সুস্থ';

  @override
  String get severityLabel => 'তীব্রতা';

  @override
  String get treatmentLabel => 'চিকিৎসা';

  @override
  String get readAloud => 'ফলাফল শোনান';

  @override
  String speechPlant(Object plantName) {
    return 'আপনার গাছ $plantName।';
  }

  @override
  String speechConfidence(Object confidence) {
    return 'বিশ্বাসযোগ্যতা $confidence শতাংশ।';
  }

  @override
  String get speechHealthy => 'গাছটি সুস্থ দেখাচ্ছে।';

  @override
  String speechDisease(Object disease, Object treatment) {
    return 'রোগ ধরা পড়েছে: $disease। $treatment';
  }
}
